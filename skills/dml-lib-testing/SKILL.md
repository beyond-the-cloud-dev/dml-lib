---
name: dml-lib-testing
description: Apex unit tests for code that saves records through DML Lib, using DML.mock() and DML.retrieveResultFor() instead of real DML. Use when writing or fixing @IsTest classes for services, controllers, trigger handlers or jobs that use new DML() or DML.Shared, when simulating a DmlException, when asserting which records were inserted, updated or deleted, or when a mocked DML still reaches the database, in a project that uses DML Lib (DML.cls), from source or as the btcdev package. Not for the production code (use dml-lib-unit-of-work).
---

# DML Lib: Testing with Mocks

`DML.mock('<identifier>').allDmls()` makes the unit of work with that identifier save nothing. Records still get fake Ids, and `DML.retrieveResultFor('<identifier>')` returns what would have been saved. The test needs no required fields, no validation rules and no triggers.

## Rules

1. The production code must call `.identifier('...')`. Without an identifier the DML can't be mocked and goes to the database.
2. Keep the identifier in a constant of the production class and use that constant in the test.
3. Call `DML.mock(...)` before the code under test commits.
4. Assert on `DML.retrieveResultFor(...)`, not on SOQL. Mocked records are not in the database.
5. Keep at least one test with real DML for code whose result depends on triggers, flows, validation rules or sharing. Mocks skip all of them.
6. If DML Lib is installed as the `btcdev` package, write `btcdev.DML.mock(...)` and `btcdev.DML.retrieveResultFor(...)`.

## Example

Production code:

```apex
public with sharing class OpportunityCloseService {
    public static final String DML_ID = 'OpportunityCloseService.close';

    public void close(List<Opportunity> opportunities) {
        DML.Committable unitOfWork = new DML().identifier(DML_ID);

        for (Opportunity opportunityRecord : opportunities) {
            unitOfWork.toUpdate(new Opportunity(Id = opportunityRecord.Id, StageName = 'Closed Won'));
            unitOfWork.toInsert(new Task(Subject = 'Send the contract', WhatId = opportunityRecord.Id));
        }

        unitOfWork.commitTransaction();
    }
}
```

Test:

```apex
@IsTest
private class OpportunityCloseServiceTest {
    private static final Opportunity DEAL = new Opportunity(Id = '006000000000001AAA');

    @IsTest
    static void closesOpportunityAndCreatesTask() {
        DML.mock(OpportunityCloseService.DML_ID).allDmls();

        Test.startTest();
        new OpportunityCloseService().close(new List<Opportunity>{ DEAL });
        Test.stopTest();

        DML.Result result = DML.retrieveResultFor(OpportunityCloseService.DML_ID);
        Opportunity updated = (Opportunity) result.updatesOf(Opportunity.SObjectType).records()[0];
        Task created = (Task) result.insertsOf(Task.SObjectType).records()[0];

        Assert.areEqual('Closed Won', updated.StageName, 'The opportunity should be closed.');
        Assert.areEqual(DEAL.Id, created.WhatId, 'The task should point to the opportunity.');
    }

    @IsTest
    static void throwsWhenUpdateFails() {
        DML.mock(OpportunityCloseService.DML_ID).allDmls().exceptionOnUpdatesFor(Opportunity.SObjectType);

        Exception thrown;
        Test.startTest();
        try {
            new OpportunityCloseService().close(new List<Opportunity>{ DEAL });
        } catch (DmlException e) {
            thrown = e;
        }
        Test.stopTest();

        Assert.areEqual('Exception thrown for UPDATE_DML operation.', thrown?.getMessage(), 'The error should reach the caller.');
    }
}
```

## What to mock

| Call after `DML.mock(id)` | Mocks |
|---|---|
| `.allDmls()` | Everything in the unit of work |
| `.allInserts()`, `.allUpdates()`, `.allUpserts()`, `.allDeletes()`, `.allUndeletes()`, `.allMerges()`, `.allPublishes()` | One kind of operation |
| `.insertsFor(Account.SObjectType)`, `.updatesFor(...)` and so on | One kind of operation on one object |
| `.exceptionOnInserts()`, `.exceptionOnUpdates()` and so on | Throws `DmlException` with the message `Exception thrown for INSERT_DML operation.` |
| `.exceptionOnInsertsFor(Account.SObjectType)` and so on | The same for one object |

- Calls can be chained, for example `.allDmls().exceptionOnUpdates()`.
- Operations you don't mock run for real. A mocked parent has a fake Id, so a child that isn't mocked fails in the database. Mock both, or neither.
- With `.allowPartialSuccess()` a mocked exception is not thrown. The records are marked as failed in the result.

## What to assert

| You check | Use |
|---|---|
| Records that were inserted | `result.insertsOf(Account.SObjectType).records()` |
| Number of records | `result.deletesOf(Case.SObjectType).records().size()` |
| Nothing was saved | `result.all().isEmpty()` |
| A lookup between new records | `contactRecord.AccountId` equals `accountRecord.Id`. Both hold fake Ids |
| The event that was published | `result.eventsOf(OrderShipped__e.SObjectType).records()` |
| The number of statements | `result.dmlStatements()`. Mocked ones count |

- Commits with the same identifier add up in one result.
- When `commitWork()` throws, nothing is stored, and `retrieveResultFor(...)` returns an empty result.
- Mocks and results also work for a Queueable that runs at `Test.stopTest()`.

## Good to know

- The check that a record has an Id still runs. `toUpdate` of a record without an Id throws `Only existing records can be updated.` even with a mock, so give test records an Id.
- Required fields, validation rules, duplicate rules, triggers and flows don't run for mocked records.
- Mocks don't change the records in any other way. Fields that a trigger or formula would fill stay empty.

## Common mistakes

| Symptom | Cause | Fix |
|---|---|---|
| The record is saved although a mock is registered | No `.identifier(...)` in the production code, or a different text | Add it, and share one constant |
| `SELECT COUNT()` returns 0 | Mocked records are not in the database | Assert on `DML.retrieveResultFor(...)` |
| `Only existing records can be updated.` | The test record has no Id | Give it an Id of the right object |
| The result is empty | `commitWork()` threw, or it ran without the identifier | Check the exception first |
| A child insert fails with an invalid Id | The parent is mocked and the child isn't | Use `.allDmls()` |
