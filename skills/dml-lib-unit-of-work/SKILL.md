---
name: dml-lib-unit-of-work
description: Saving Salesforce records in Apex with DML Lib (DML.cls), the new DML().toInsert(...).commitWork() unit of work. Use when writing, changing or reviewing any insert, update, upsert, delete, undelete or merge, Database.insert and similar calls, EventBus.publish, saving a parent and its children together, filling lookups between new records, partial success, savepoints and rollback, or access mode for DML, in a project that uses DML Lib (DML.cls), from source or as the btcdev package. Not for mocking DML in tests (use dml-lib-testing).
---

# DML Lib: Unit of Work

Register all changes on one `new DML()` and save them with one `commitWork()`. The library puts records of the same object into one statement, saves parents before children and fills the lookups between them.

## Rules

1. Don't write `insert`, `update`, `upsert`, `delete`, `undelete`, `merge`, `Database.insert(...)` or `EventBus.publish(...)`. Register the records on `new DML()` instead.
2. Nothing is saved until `commitWork()` or `commitTransaction()` runs. Registering records in a loop is fine. Committing in a loop is not.
3. Connect new records with `withRelationship`, not by inserting the parent first and copying its Id.
4. The default is **user mode**: object permissions, field permissions and sharing of the running user apply. Add `.systemMode()` only when the code must work for users without that access, such as trigger logic.
5. `commitWork()` sets no savepoint. If a later statement fails and the exception is caught, the earlier ones stay saved. Use `commitTransaction()` when all changes must be saved together or not at all.
6. For updates, register a record that holds only the Id and the changed fields, not the record you queried. Otherwise old values of the other fields are written back.
7. Add `.identifier('<Class>.<method>')` to every unit of work that tests should mock.
8. If DML Lib is installed as the `btcdev` package (existing code calls `btcdev.DML`, or `sf package installed list` shows DML Lib), write `btcdev.DML` everywhere, including `btcdev.DML.Record(...)`.

## Example

```apex
public with sharing class CustomerOnboardingService {
    public static final String DML_ID = 'CustomerOnboardingService.onboard';

    public Account onboard(String companyName, List<Contact> contacts) {
        Account customer = new Account(Name = companyName);

        new DML()
            .toInsert(customer)
            .toInsert(DML.Records(contacts).withRelationship(Contact.AccountId, customer))
            .toInsert(
                DML.Record(new Opportunity(Name = companyName + ' - first deal', StageName = 'Prospecting', CloseDate = Date.today().addDays(30)))
                    .withRelationship(Opportunity.AccountId, customer)
            )
            .identifier(DML_ID)
            .commitTransaction();

        return customer;
    }
}
```

Three statements save all of it, whatever the number of contacts. Afterwards `customer.Id` and `contacts[0].AccountId` are filled.

## Registering records

| You need to | Call |
|---|---|
| Insert, update, upsert | `toInsert`, `toUpdate`, `toUpsert` with a record, a list, `DML.Record(...)` or `DML.Records(...)` |
| Upsert by external Id | `toUpsert(records, Account.ExternalId__c)` |
| Delete, undelete | `toDelete`, `toUndelete` with a record, an Id, or a list or set of them |
| Delete without the recycle bin | `toHardDelete(...)` |
| Merge duplicates | `toMerge(masterRecord, duplicates)` |
| Publish a platform event | `toPublish(event)` |

- Change records you know only by Id, without a query: `toUpdate(DML.Records(accountIds).with(Account.Rating, 'Hot'))`.
- `DML.Records(...)` applies every `with` and `withRelationship` to all of its records.
- Every list holds records of one object type. A mixed list throws.
- Empty lists are fine, so no `isEmpty()` check is needed. `null` throws.
- Register records in any order. A parent can be registered after its child, but it must be registered or already have an Id. If not, the commit throws `Related record has no Id and is not registered in the unit of work.`
- For a parent you know only by external Id: `withRelationship(Contact.AccountId, Account.ExternalId__c, 'EXT-001')`.
- A record inserted in the unit of work can also be updated in it: `.toUpdate(DML.Record(customer).with(Account.Description, '...'))`.

## Execution order

1. Insert and upsert, parents first
2. Update
3. Merge
4. Delete
5. Undelete
6. Publish

To delete before inserting, pass the order to the constructor and list every operation you use:

```apex
new DML(new List<DML.OperationType>{ DML.OperationType.DELETE_DML, DML.OperationType.INSERT_DML })
    .toDelete(oldRates)
    .toInsert(newRates)
    .commitTransaction();
```

A custom order turns the automatic sorting off. Within it, register parents before children.

## Saving

| Method | Behavior |
|---|---|
| `commitWork()` | Saves. Throws on the first error. Earlier statements stay saved if you catch the exception |
| `commitTransaction()` | The same, with a savepoint and a rollback of everything on error. Costs two more DML statements. Doesn't work with `allowPartialSuccess()` |
| `dryRun()` | Runs everything and rolls it back. Uses real limits |
| `insertImmediately(...)`, `updateImmediately(...)` and others | Run now, outside the unit of work, and return `DML.OperationResult` |

Records keep the Id they got even after a rollback or a `dryRun()`. Registering the same variables for insert again throws `Only records without an Id can be registered as new.` Build new records for the second attempt.

A rollback doesn't take back platform events that use Publish Immediately.

## Options

| Option | Effect |
|---|---|
| `.systemMode()` | Skips object and field permissions. Sharing then follows the calling class |
| `.systemMode().withoutSharing()` | Skips sharing as well. A common choice for trigger logic |
| `.systemMode().withSharing()` | Skips permissions, keeps sharing |
| `.allowPartialSuccess()` | Saves the valid rows and reports the rest in the result, without an exception |
| `.skipDuplicateRules()` | Saves despite duplicate rule alerts |
| `.combineOnDuplicate()` | Joins two registrations of the same record into one. Works for everything except inserts |
| `.chunkSize(50)` | Splits the records into statements of this size, all in one transaction |
| `.commitHook(new MyHook())` | Runs code before and after the commit (`DML.Hook`) |

In user mode `.withoutSharing()` has no effect, because user mode always applies sharing.

## Results and partial success

```apex
public with sharing class LeadImportService {
    public List<String> importLeads(List<Lead> leads) {
        DML.Result result = new DML().toInsert(leads).allowPartialSuccess().identifier('LeadImportService.importLeads').commitWork();

        List<String> messages = new List<String>();
        for (DML.RecordResult recordResult : result.insertsOf(Lead.SObjectType).recordResults()) {
            if (!recordResult.isSuccess()) {
                messages.add(recordResult.errors()[0].message());
            }
        }
        return messages;
    }
}
```

- `result.hasFailures()`, `result.failures()` and `result.errors()` cover all operations.
- `result.insertsOf(Lead.SObjectType)` gives one operation, with `successes()`, `failures()` and `recordResults()`. There is one method per operation: `updatesOf`, `upsertsOf`, `deletesOf`, `undeletesOf`, `mergesOf`, `eventsOf`.
- With `allowPartialSuccess()` always read the result. Nothing else tells you that rows failed.
- To log every failed operation in the org, implement `DML.Logger` in one class. The library finds it by itself.

## Work from several classes

`DML.Shared` is one unit of work for the whole transaction. Services register on it, and one owner, such as a controller or the trigger handler, commits:

```apex
DML.Shared.toUpdate(accounts);
DML.Shared.toInsert(tasks);

DML.Shared.commitWork();
```

Options set on `DML.Shared` stay on for everyone until the transaction ends. For different options use a separate `new DML()`. Work that nobody commits is lost without an error.

Passing a `DML.Committable` as a method parameter does the same with a clear owner, and is easier to follow in new code.

## Common mistakes

| Mistake | Fix |
|---|---|
| `new DML().toInsert(record);` without a commit | Add `.commitWork()` |
| Inserting the parent, then setting `AccountId = parent.Id` | One unit of work with `withRelationship(Contact.AccountId, parent)` |
| `.with(Contact.AccountId, accountRecord)` | `with` takes a value. Use `withRelationship` for a record |
| `Duplicate records found during registration.` on an update | The same record is registered twice. Register it once, or add `.combineOnDuplicate()` |
| The same error on an insert | The same variable is registered twice. Remove one registration |
| `.allowPartialSuccess().commitTransaction()` | Throws. Use `commitWork()`, or drop partial success |
| Updating a queried record as a whole | `new Account(Id = accountRecord.Id, Rating = 'Hot')` |
| `DML.Commitable` | It is `DML.Committable` since version 4.0.0 |
