/**
 * Copyright (c) 2026 Beyond The Cloud Sp. z o.o. (BeyondTheCloud.Dev)
 * Licensed under the MIT License (https://github.com/beyond-the-cloud-dev/dml-lib/blob/main/LICENSE)
 *
 * v4.2.0
 *
 * PMD False Positives:
 * - CyclomaticComplexity: It is a library and we tried to put everything into ONE class
 * - CognitiveComplexity: It is a library and we tried to put everything into ONE class
 * - ApexUnitTestClassShouldHaveRunAs: System.runAs is used to test fls and sharing modes
 * - NcssMethodCount: Some methods are longer because of amount of assertions
 * - NcssTypeCount: It is a library and we tried to put everything into ONE class
 **/
@SuppressWarnings('PMD.CyclomaticComplexity,PMD.CognitiveComplexity,PMD.ApexUnitTestClassShouldHaveRunAs,PMD.NcssMethodCount,PMD.NcssTypeCount')
@IsTest
private class DML_Test {

    @IsTest
    static void toInsertWithEmptyRecords() {
        // Test
        Test.startTest();
        Integer dmlStatementsBefore = Limits.getDMLStatements();

        DML.Result result = new DML().toInsert(new List<Account>()).commitWork();

        Integer dmlStatementsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be inserted to the database.');
        Assert.areEqual(0, dmlStatementsAfter - dmlStatementsBefore, 'No DML statements should be executed.');
        Assert.areEqual(0, result.inserts().size(), 'Inserted operation result should contain 0 results.');
        Assert.areEqual(0, result.upserts().size(), 'Upserted operation result should contain 0 results.');
        Assert.areEqual(0, result.updates().size(), 'Updated operation result should contain 0 results.');
        Assert.areEqual(0, result.deletes().size(), 'Deleted operation result should contain 0 results.');
        Assert.areEqual(0, result.undeletes().size(), 'Undeleted operation result should contain 0 results.');
        Assert.areEqual(0, result.merges().size(), 'Merged operation result should contain 0 results.');
        Assert.areEqual(0, result.events().size(), 'Published operation result should contain 0 results.');
    }


    @IsTest
    static void toUpdateWithEmptyRecordIds() {
        // Setup
        List<Id> recordIds = new List<Id>();

        // Test
        Test.startTest();
        Integer dmlStatementsBefore = Limits.getDMLStatements();

        DML.Result result = new DML().toUpdate(DML.Records(recordIds)).commitWork();

        Integer dmlStatementsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        Assert.areEqual(0, dmlStatementsAfter - dmlStatementsBefore, 'No DML statements should be executed.');

        Assert.areEqual(0, result.inserts().size(), 'Inserted operation result should contain 0 results.');
        Assert.areEqual(0, result.upserts().size(), 'Upserted operation result should contain 0 results.');
        Assert.areEqual(0, result.updates().size(), 'Updated operation result should contain 0 results.');
        Assert.areEqual(0, result.deletes().size(), 'Deleted operation result should contain 0 results.');
        Assert.areEqual(0, result.undeletes().size(), 'Undeleted operation result should contain 0 results.');
        Assert.areEqual(0, result.merges().size(), 'Merged operation result should contain 0 results.');
        Assert.areEqual(0, result.events().size(), 'Published operation result should contain 0 results.');
    }

    @IsTest
    static void toUpdateWithEmptyRecords() {
        // Test
        Test.startTest();
        Integer dmlStatementsBefore = Limits.getDMLStatements();

        DML.Result result = new DML().toUpdate(new List<Account>()).commitWork();

        Integer dmlStatementsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be updated in the database.');
        Assert.areEqual(0, dmlStatementsAfter - dmlStatementsBefore, 'No DML statements should be executed.');
        Assert.areEqual(0, result.inserts().size(), 'Inserted operation result should contain 0 results.');
        Assert.areEqual(0, result.upserts().size(), 'Upserted operation result should contain 0 results.');
        Assert.areEqual(0, result.updates().size(), 'Updated operation result should contain 1 result.');
        Assert.areEqual(0, result.deletes().size(), 'Deleted operation result should contain 0 results.');
        Assert.areEqual(0, result.undeletes().size(), 'Undeleted operation result should contain 0 results.');
        Assert.areEqual(0, result.merges().size(), 'Merged operation result should contain 0 results.');
        Assert.areEqual(0, result.events().size(), 'Published operation result should contain 0 results.');
    }


    @IsTest
    static void toUpsertWithEmptyRecords() {
        // Test
        Test.startTest();
        Integer dmlStatementsBefore = Limits.getDMLStatements();

        DML.Result result = new DML().toUpsert(new List<Account>()).commitWork();

        Integer dmlStatementsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be upserted in the database.');
        Assert.areEqual(0, dmlStatementsAfter - dmlStatementsBefore, 'No DML statements should be executed.');
        Assert.areEqual(0, result.inserts().size(), 'Inserted operation result should contain 0 results.');
        Assert.areEqual(0, result.upserts().size(), 'Upserted operation result should contain 1 result.');
        Assert.areEqual(0, result.updates().size(), 'Updated operation result should contain 0 results.');
        Assert.areEqual(0, result.deletes().size(), 'Deleted operation result should contain 0 results.');
        Assert.areEqual(0, result.undeletes().size(), 'Undeleted operation result should contain 0 results.');
        Assert.areEqual(0, result.merges().size(), 'Merged operation result should contain 0 results.');
        Assert.areEqual(0, result.events().size(), 'Published operation result should contain 0 results.');
    }


    @IsTest
    static void toDeleteWithoutExistingIds() {
        // Setup
        Account account = getAccount(1);

        DmlException expectedException = null;

        // Test
        Test.startTest();
        try {
            new DML().toDelete(account).commitWork();
        } catch (DmlException e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
        Assert.areEqual('Only existing records can be registered as deleted.', expectedException.getMessage(), 'Expected exception message should be thrown.');
    }

    @IsTest
    static void toDeleteWithEmptyRecords() {
        // Test
        Test.startTest();
        Integer dmlStatementsBefore = Limits.getDMLStatements();

        DML.Result result = new DML().toDelete(new List<Account>()).commitWork();

        Integer dmlStatementsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be deleted from the database.');
        Assert.areEqual(0, dmlStatementsAfter - dmlStatementsBefore, 'No DML statements should be executed.');
        Assert.areEqual(0, result.inserts().size(), 'Inserted operation result should contain 0 results.');
        Assert.areEqual(0, result.upserts().size(), 'Upserted operation result should contain 0 results.');
        Assert.areEqual(0, result.updates().size(), 'Updated operation result should contain 0 results.');
        Assert.areEqual(0, result.deletes().size(), 'Deleted operation result should contain 1 result.');
        Assert.areEqual(0, result.undeletes().size(), 'Undeleted operation result should contain 0 results.');
        Assert.areEqual(0, result.merges().size(), 'Merged operation result should contain 0 results.');
        Assert.areEqual(0, result.events().size(), 'Published operation result should contain 0 results.');
    }


    @IsTest
    static void toHardDeleteWithEmptyRecords() {
        // Test
        Test.startTest();
        Integer dmlStatementsBefore = Limits.getDMLStatements();

        DML.Result result = new DML().toHardDelete(new List<Account>()).commitWork();

        Integer dmlStatementsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be deleted from the database.');
        Assert.areEqual(0, dmlStatementsAfter - dmlStatementsBefore, 'No DML statements should be executed.');
        Assert.areEqual(0, result.inserts().size(), 'Inserted operation result should contain 0 results.');
        Assert.areEqual(0, result.upserts().size(), 'Upserted operation result should contain 0 results.');
        Assert.areEqual(0, result.updates().size(), 'Updated operation result should contain 0 results.');
        Assert.areEqual(0, result.deletes().size(), 'Deleted operation result should contain 0 results.');
        Assert.areEqual(0, result.undeletes().size(), 'Undeleted operation result should contain 0 results.');
        Assert.areEqual(0, result.merges().size(), 'Merged operation result should contain 0 results.');
        Assert.areEqual(0, result.events().size(), 'Published operation result should contain 0 results.');
    }

    @IsTest
    static void toHardDeleteWithoutExistingIds() {
        // Setup
        Account account = getAccount(1);

        DmlException expectedException = null;

        // Test
        Test.startTest();
        try {
            new DML().toHardDelete(account).commitWork();
        } catch (DmlException e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
        Assert.areEqual('Only existing records can be registered as deleted.', expectedException.getMessage(), 'Expected exception message should be thrown.');
    }


    @IsTest
    static void toUndeleteWithEmptyRecords() {
        // Test
        Test.startTest();
        Integer dmlStatementsBefore = Limits.getDMLStatements();

        DML.Result result = new DML().toUndelete(new List<Account>()).commitWork();

        Integer dmlStatementsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be undeleted in the database.');
        Assert.areEqual(0, dmlStatementsAfter - dmlStatementsBefore, 'No DML statements should be executed.');
        Assert.areEqual(0, result.inserts().size(), 'Inserted operation result should contain 0 results.');
        Assert.areEqual(0, result.upserts().size(), 'Upserted operation result should contain 0 results.');
        Assert.areEqual(0, result.updates().size(), 'Updated operation result should contain 0 results.');
        Assert.areEqual(0, result.deletes().size(), 'Deleted operation result should contain 0 results.');
        Assert.areEqual(0, result.undeletes().size(), 'Undeleted operation result should contain 1 result.');
        Assert.areEqual(0, result.merges().size(), 'Merged operation result should contain 0 results.');
        Assert.areEqual(0, result.events().size(), 'Published operation result should contain 0 results.');
    }


    @IsTest
    static void toPublishWithEmptyRecords() {
        // Test
        Test.startTest();
        Integer dmlStatementsBefore = Limits.getDMLStatements();

        DML.Result result = new DML().toPublish(new List<FlowOrchestrationEvent>()).commitWork();

        Integer dmlStatementsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        Assert.areEqual(0, dmlStatementsAfter - dmlStatementsBefore, 'No DML statements should be executed.');
        Assert.areEqual(0, result.inserts().size(), 'Inserted operation result should contain 0 results.');
        Assert.areEqual(0, result.upserts().size(), 'Upserted operation result should contain 0 results.');
        Assert.areEqual(0, result.updates().size(), 'Updated operation result should contain 0 results.');
        Assert.areEqual(0, result.deletes().size(), 'Deleted operation result should contain 0 results.');
        Assert.areEqual(0, result.undeletes().size(), 'Undeleted operation result should contain 0 results.');
        Assert.areEqual(0, result.merges().size(), 'Merged operation result should contain 0 results.');
        Assert.areEqual(0, result.events().size(), 'Published operation result should contain 1 result.');
    }


    @SuppressWarnings('PMD.ApexUnitTestClassShouldHaveAsserts')
    @IsTest
    static void preview() {
        // Setup
        Account account = getAccount(1);

        // Test
        new DML().toInsert(account).preview();
    }

    // CONFIGURATION

    @IsTest
    static void commitTransactionWhenExceptionIsThrown() {
        // Setup
        Account account = getAccount(1);
        account.Name = null;

        Exception expectedException = null;

        // Test
        Test.startTest();
        try {
            new DML().toInsert(account).toInsert(account).commitTransaction();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception should be thrown.');
    }

    @IsTest
    static void commitTransactionWhenAllOrNoneIsFalse() {
        // Setup
        Account account = getAccount(1);

        // Test
        Test.startTest();
        Exception expectedException = null;

        try {
            new DML().toInsert(account).allowPartialSuccess().commitTransaction();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception should be thrown.');
        Assert.areEqual('commitTransaction() is not supported when allOrNone=false', expectedException.getMessage(), 'Expected exception message should be thrown.');
    }

    @IsTest
    static void commitTransactionWhenOptionsAllOrNoneIsFalse() {
        // Setup
        Database.DmlOptions options = new Database.DmlOptions();
        options.optAllOrNone = false;

        // Test
        Test.startTest();
        Exception expectedException = null;

        try {
            new DML().options(options).toInsert(new List<Account>{ getAccount(1), new Account() }).commitTransaction();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception should be thrown.');
        Assert.areEqual('commitTransaction() is not supported when allOrNone=false', expectedException.getMessage(), 'Expected exception message should be thrown.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be inserted in the database.');
    }

    @IsTest
    static void discardWork() {
        // Setup
        Account account = getAccount(1);

        // Test
        Test.startTest();
        Integer dmlStatementsBefore = Limits.getDMLStatements();

        DML.Result result = new DML().toInsert(account).discardWork().commitWork();

        Integer dmlStatementsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        Assert.areEqual(0, dmlStatementsAfter - dmlStatementsBefore, 'DML statements should be 0, because work was discarded.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'Account should not be inserted.');

        Assert.areEqual(0, result.inserts().size(), 'Result should contain 0 insert operation results.');
        Assert.areEqual(0, result.updates().size(), 'Result should contain 0 update operation results.');
        Assert.areEqual(0, result.upserts().size(), 'Result should contain 0 upsert operation results.');
        Assert.areEqual(0, result.deletes().size(), 'Result should contain 0 delete operation results.');
        Assert.areEqual(0, result.undeletes().size(), 'Result should contain 0 undelete operation results.');
        Assert.areEqual(0, result.events().size(), 'Result should contain 0 publish operation results.');
    }


    @IsTest
    static void retrieveResultForWhenIncorrectIdentifierIsUsed() {
        // Test
        Test.startTest();
        DML.Result result = DML.retrieveResultFor('dmlMockId');
        Test.stopTest();

        // Verify
        Assert.isNotNull(result, 'Empty result should be returned for an unknown identifier.');
        Assert.areEqual(0, result.all().size(), 'Result should contain 0 operation results.');
        Assert.areEqual(0, result.inserts().size(), 'Inserted operation result should contain 0 results.');
        Assert.areEqual(0, result.upserts().size(), 'Upserted operation result should contain 0 results.');
        Assert.areEqual(0, result.updates().size(), 'Updated operation result should contain 0 results.');
        Assert.areEqual(0, result.deletes().size(), 'Deleted operation result should contain 0 results.');
        Assert.areEqual(0, result.undeletes().size(), 'Undeleted operation result should contain 0 results.');
        Assert.areEqual(0, result.merges().size(), 'Merged operation result should contain 0 results.');
        Assert.areEqual(0, result.events().size(), 'Published operation result should contain 0 results.');
    }

    @IsTest
    static void mockAllDmls() {
        // Setup
        Account account1 = getAccount(1);

        Contact contact1 = getContact(1);
        contact1.Id = DML.randomIdGenerator.get(Contact.SObjectType);

        Opportunity opportunity1 = getOpportunity(1);
        opportunity1.Id = DML.randomIdGenerator.get(Opportunity.SObjectType);

        DML.mock('dmlMockId').allDmls();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();
        new DML().toInsert(account1).toUpdate(contact1).toDelete(opportunity1).identifier('dmlMockId').commitWork();
        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        // Verify
        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be inserted to the database.');
        Assert.areEqual(0, [SELECT COUNT() FROM Contact], 'No records should be inserted to the database.');
        Assert.areEqual(0, [SELECT COUNT() FROM Opportunity], 'No records should be deleted from the database.');
        Assert.areEqual(1, result.inserts().size(), 'Inserted operation result should contain 1 result.');
        Assert.areEqual(1, result.updates().size(), 'Updated operation result should contain 1 result.');
        Assert.areEqual(1, result.deletes().size(), 'Deleted operation result should contain 1 result.');
        Assert.areEqual(Account.SObjectType, result.insertsOf(Account.SObjectType).objectType(), 'Inserted operation result should contain Account object type.');
        Assert.areEqual(Contact.SObjectType, result.updatesOf(Contact.SObjectType).objectType(), 'Updated operation result should contain Contact object type.');
        Assert.areEqual(Opportunity.SObjectType, result.deletesOf(Opportunity.SObjectType).objectType(), 'Deleted operation result should contain Opportunity object type.');
        Assert.areEqual(DML.OperationType.INSERT_DML, result.insertsOf(Account.SObjectType).operationType(), 'Inserted operation result should contain insert type.');
        Assert.areEqual(DML.OperationType.UPDATE_DML, result.updatesOf(Contact.SObjectType).operationType(), 'Updated operation result should contain update type.');
        Assert.areEqual(DML.OperationType.DELETE_DML, result.deletesOf(Opportunity.SObjectType).operationType(), 'Deleted operation result should contain delete type.');
    }


    @IsTest
    static void resultWhenNoOperations() {
        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        DML.Result result = new DML().commitWork();

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be executed.');
        Assert.areEqual(0, result.all().size(), 'Result should contain 0 operation results.');
        Assert.areEqual(0, result.inserts().size(), 'Result should contain 0 insert operation results.');
        Assert.areEqual(0, result.updates().size(), 'Result should contain 0 update operation results.');
        Assert.areEqual(0, result.upserts().size(), 'Result should contain 0 upsert operation results.');
        Assert.areEqual(0, result.deletes().size(), 'Result should contain 0 delete operation results.');
        Assert.areEqual(0, result.undeletes().size(), 'Result should contain 0 undelete operation results.');
        Assert.areEqual(0, result.merges().size(), 'Result should contain 0 merge operation results.');
        Assert.areEqual(0, result.events().size(), 'Result should contain 0 publish operation results.');
    }


    @IsTest
    static void resultHasFailuresWhenAnyOperationFails() {
        // Setup
        Account account1 = getAccount(1);
        Contact contact1 = getContact(1);
        contact1.Id = DML.randomIdGenerator.get(Contact.SObjectType);

        DML.mock('dmlMockId').allInserts().exceptionOnUpdates();

        // Test
        Test.startTest();
        DML.Result result = new DML().toInsert(account1).toUpdate(contact1).allowPartialSuccess().identifier('dmlMockId').commitWork();
        Test.stopTest();

        // Verify
        Assert.isTrue(result.hasFailures(), 'Result should have failures, because the Contact update failed.');
        Assert.areEqual(1, result.failures().size(), 'Result should contain 1 failed record.');
        Assert.areEqual(contact1, result.failures()[0], 'Result should contain the failed Contact.');
        Assert.areEqual(1, result.errors().size(), 'Result should contain 1 error.');
    }

    @IsTest
    static void resultHasNoFailuresWhenAllOperationsSucceed() {
        // Setup
        Account account1 = getAccount(1);
        Contact contact1 = getContact(1);

        DML.mock('dmlMockId').allInserts();

        // Test
        Test.startTest();
        DML.Result result = new DML().toInsert(account1).toInsert(contact1).identifier('dmlMockId').commitWork();
        Test.stopTest();

        // Verify
        Assert.isFalse(result.hasFailures(), 'Result should not have failures.');
        Assert.areEqual(0, result.failures().size(), 'Result should contain 0 failed records.');
        Assert.areEqual(0, result.errors().size(), 'Result should contain 0 errors.');
    }

    @IsTest
    static void selfDependency() {
        // Setup
        Account account1 = getAccount(1);

        // Test
        Test.startTest();
        Exception expectedException = null;
        try {
            new DML().toInsert(DML.Record(account1).withRelationship(Account.ParentId, account1)).commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
        Assert.isTrue(expectedException.getMessage().contains('Self-dependency detected for record: ' + account1.Id), 'Expected exception message should be thrown.');
    }

    @IsTest
    static void cyclicDependency() {
        // Setup
        Account account1 = new Account(Id = DML.randomIdGenerator.get(Account.SObjectType));
        Account account2 = new Account(Id = DML.randomIdGenerator.get(Account.SObjectType));

        // Test
        Test.startTest();
        Exception expectedException = null;
        try {
            new DML()
                .toUpsert(DML.Record(account1).withRelationship(Account.ParentId, account2))
                .toUpsert(DML.Record(account2).withRelationship(Account.ParentId, account1))
                .commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
        Assert.isTrue(expectedException.getMessage().contains('Cyclic dependencies detected among records.'), 'Expected exception message should be thrown.');
    }

    @IsTest
    static void toInsertWithTwoRelationshipsToSameParentWithMocking() {
        // Setup
        Account newAccount = getAccount(1);
        Asset newAsset = getAsset(1);

        DML.mock('dmlMockId').allInserts();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML()
            .toInsert(newAccount)
            .toInsert(DML.Record(newAsset).withRelationship(Asset.AccountId, newAccount).withRelationship(Asset.AssetServicedById, newAccount))
            .identifier('dmlMockId')
            .commitWork();

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        // Verify
        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(1, result.insertsOf(Account.SObjectType).records().size(), 'Account should be inserted.');
        Assert.areEqual(1, result.insertsOf(Asset.SObjectType).records().size(), 'Asset should be inserted.');
        Assert.isNotNull(newAccount.Id, 'Account should have mocked Id.');
        Assert.areEqual(newAccount.Id, newAsset.AccountId, 'Asset should be related to Account.');
        Assert.areEqual(newAccount.Id, newAsset.AssetServicedById, 'Asset should be serviced by the same Account.');
    }

    @IsTest
    static void toInsertSingleRecordWithMocking() {
        // Setup
        Account account1 = getAccount(1);

        DML.mock('dmlMockId').allInserts();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML().toInsert(account1).identifier('dmlMockId').commitWork();

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        // Verify
        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be inserted to the database.');
        Assert.areEqual(1, result.inserts().size(), 'Inserted operation result should contain 1 result.');
        Assert.areEqual(Account.SObjectType, result.insertsOf(Account.SObjectType).objectType(), 'Inserted operation result should contain Account object type.');
        Assert.areEqual(DML.OperationType.INSERT_DML, result.insertsOf(Account.SObjectType).operationType(), 'Inserted operation result should contain insert type.');
        Assert.areEqual(1, result.insertsOf(Account.SObjectType).records().size(), 'Inserted operation result should contain the inserted record.');
        Assert.areEqual(1, result.insertsOf(Account.SObjectType).recordResults().size(), 'Inserted operation result should contain the inserted record results.');
        Assert.isTrue(result.insertsOf(Account.SObjectType).recordResults()[0].isSuccess(), 'Inserted operation result should contain a successful record result.');
        Assert.isNotNull(result.insertsOf(Account.SObjectType).recordResults()[0].id(), 'Inserted operation result should contain a mocked record Id.');
        Assert.isNotNull(result.insertsOf(Account.SObjectType).recordResults()[0].record(), 'Inserted operation record result should contain the record.');
        Assert.areEqual(account1.Id, result.insertsOf(Account.SObjectType).recordResults()[0].record().Id, 'Record result should return the mocked record.');
        Assert.isNotNull(account1.Id, 'Account should have mocked Id.');
    }

    @IsTest
    static void toInsertSingleRecordWithMockingAndRelationship() {
        // Setup
        Account account1 = getAccount(1);
        Contact contact1 = getContact(1);

        DML.mock('dmlMockId').allInserts();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML().toInsert(account1).toInsert(DML.Record(contact1).withRelationship(Contact.AccountId, account1)).identifier('dmlMockId').commitWork();

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        // Verify
        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be inserted to the database.');
        Assert.areEqual(0, [SELECT COUNT() FROM Contact], 'No records should be inserted to the database.');
        Assert.areEqual(2, result.inserts().size(), 'Inserted operation result should contain 1 result.');

        DML.OperationResult accountResult = result.insertsOf(Account.SObjectType);

        Assert.areEqual(Account.SObjectType, accountResult.objectType(), 'Inserted operation result should contain Account object type.');
        Assert.areEqual(DML.OperationType.INSERT_DML, accountResult.operationType(), 'Inserted operation result should contain insert type.');
        Assert.areEqual(1, accountResult.records().size(), 'Inserted operation result should contain the inserted record.');
        Assert.areEqual(1, accountResult.recordResults().size(), 'Inserted operation result should contain the inserted record results.');
        Assert.isTrue(accountResult.recordResults()[0].isSuccess(), 'Inserted operation result should contain a successful record result.');
        Assert.isNotNull(accountResult.recordResults()[0].id(), 'Inserted operation result should contain a mocked record Id.');
        Assert.isNotNull(account1.Id, 'Account should have mocked Id.');

        DML.OperationResult contactResult = result.insertsOf(Contact.SObjectType);

        Assert.areEqual(Contact.SObjectType, contactResult.objectType(), 'Inserted operation result should contain Contact object type.');
        Assert.areEqual(DML.OperationType.INSERT_DML, contactResult.operationType(), 'Inserted operation result should contain insert type.');
        Assert.areEqual(1, contactResult.records().size(), 'Inserted operation result should contain the inserted record.');
        Assert.areEqual(1, contactResult.recordResults().size(), 'Inserted operation result should contain the inserted record results.');
        Assert.isTrue(contactResult.recordResults()[0].isSuccess(), 'Inserted operation result should contain a successful record result.');
        Assert.isNotNull(contactResult.recordResults()[0].id(), 'Inserted operation result should contain a mocked record Id.');
        Assert.isNotNull(contact1.Id, 'Contact should have mocked Id.');
    }

    @IsTest
    static void toInsertMultipleRecordsWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        Account account2 = getAccount(2);

        DML.mock('dmlMockId').allInserts();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML().toInsert(account1).toInsert(account2).identifier('dmlMockId').commitWork();

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        // Verify
        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be inserted to the database.');
        Assert.areEqual(1, result.inserts().size(), 'Inserted operation result should contain 1 result.');
        Assert.areEqual(Account.SObjectType, result.insertsOf(Account.SObjectType).objectType(), 'Inserted operation result should contain Account object type.');
        Assert.areEqual(DML.OperationType.INSERT_DML, result.insertsOf(Account.SObjectType).operationType(), 'Inserted operation result should contain insert type.');
        Assert.areEqual(2, result.insertsOf(Account.SObjectType).records().size(), 'Inserted operation result should contain the inserted records.');
        Assert.areEqual(2, result.insertsOf(Account.SObjectType).recordResults().size(), 'Inserted operation result should contain the inserted record results.');
        Assert.isTrue(result.insertsOf(Account.SObjectType).recordResults()[0].isSuccess(), 'Inserted operation result should contain a successful record result.');
        Assert.isTrue(result.insertsOf(Account.SObjectType).recordResults()[1].isSuccess(), 'Inserted operation result should contain a successful record result.');
        Assert.isNotNull(result.insertsOf(Account.SObjectType).recordResults()[0].id(), 'Inserted operation result should contain a mocked record Id.');
        Assert.isNotNull(result.insertsOf(Account.SObjectType).recordResults()[1].id(), 'Inserted operation result should contain a mocked record Id.');
        Assert.isNotNull(account1.Id, 'Account should have mocked Id.');
        Assert.isNotNull(account2.Id, 'Account 2 should have mocked Id.');
    }

    @IsTest
    static void toInsertMultipleRecordTypesWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        Contact contact1 = getContact(1);

        DML.mock('dmlMockId').allInserts();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML().toInsert(account1).toInsert(contact1).identifier('dmlMockId').commitWork();

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        // Verify
        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be inserted to the database.');
        Assert.areEqual(0, [SELECT COUNT() FROM Contact], 'No records should be inserted to the database.');
        Assert.areEqual(2, result.inserts().size(), 'Inserted operation result should contain 2 results.');
        Assert.areEqual(Account.SObjectType, result.insertsOf(Account.SObjectType).objectType(), 'Inserted operation result should contain Account object type.');
        Assert.areEqual(Contact.SObjectType, result.insertsOf(Contact.SObjectType).objectType(), 'Inserted operation result should contain Contact object type.');
        Assert.areEqual(DML.OperationType.INSERT_DML, result.insertsOf(Account.SObjectType).operationType(), 'Inserted operation result should contain insert type.');
        Assert.areEqual(DML.OperationType.INSERT_DML, result.insertsOf(Contact.SObjectType).operationType(), 'Inserted operation result should contain insert type.');
        Assert.areEqual(1, result.insertsOf(Account.SObjectType).records().size(), 'Inserted operation result should contain the inserted record.');
        Assert.areEqual(1, result.insertsOf(Account.SObjectType).recordResults().size(), 'Inserted operation result should contain the inserted record results.');
        Assert.areEqual(1, result.insertsOf(Contact.SObjectType).records().size(), 'Inserted operation result should contain the inserted record.');
        Assert.areEqual(1, result.insertsOf(Contact.SObjectType).recordResults().size(), 'Inserted operation result should contain the inserted record results.');
        Assert.isTrue(result.insertsOf(Account.SObjectType).recordResults()[0].isSuccess(), 'Inserted operation result should contain a successful record result.');
        Assert.isTrue(result.insertsOf(Contact.SObjectType).recordResults()[0].isSuccess(), 'Inserted operation result should contain a successful record result.');
        Assert.isNotNull(result.insertsOf(Account.SObjectType).recordResults()[0].id(), 'Inserted operation result should contain a mocked record Id.');
        Assert.isNotNull(result.insertsOf(Contact.SObjectType).recordResults()[0].id(), 'Inserted operation result should contain a mocked record Id.');
        Assert.isNotNull(account1.Id, 'Account should have mocked Id.');
        Assert.isNotNull(contact1.Id, 'Contact should have mocked Id.');
    }

    @IsTest
    static void toInsertWithEmptyRecordWhenMocking() {
        // Setup
        DML.mock('dmlMockId').allInserts();

        // Test
        Test.startTest();
        Integer dmlStatementsBefore = Limits.getDMLStatements();

        new DML().toInsert(new List<Account>()).identifier('dmlMockId').commitWork();

        Integer dmlStatementsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be inserted to the database.');
        Assert.areEqual(0, dmlStatementsAfter - dmlStatementsBefore, 'No DML statements should be executed.');

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        Assert.areEqual(0, result.inserts().size(), 'Inserted operation result should contain 0 results.');
        Assert.areEqual(0, result.upserts().size(), 'Upserted operation result should contain 0 results.');
        Assert.areEqual(0, result.updates().size(), 'Updated operation result should contain 0 results.');
        Assert.areEqual(0, result.deletes().size(), 'Deleted operation result should contain 0 results.');
        Assert.areEqual(0, result.undeletes().size(), 'Undeleted operation result should contain 0 results.');
        Assert.areEqual(0, result.merges().size(), 'Merged operation result should contain 0 results.');
        Assert.areEqual(0, result.events().size(), 'Published operation result should contain 0 results.');
    }

    @IsTest
    static void toInsertWithMockingException() {
        // Setup
        Account account1 = getAccount(1);

        DML.mock('dmlMockId').exceptionOnInserts();

        Exception expectedException = null;

        // Test
        Test.startTest();
        try {
            new DML().toInsert(account1).identifier('dmlMockId').commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
    }

    @IsTest
    static void toInsertWithMockingExceptionWhenAllOrNoneIsSet() {
        // Setup
        Account account1 = getAccount(1);

        DML.mock('dmlMockId').exceptionOnInserts();

        Exception expectedException = null;
        DML.Result result = null;

        // Test
        Test.startTest();
        try {
            result = new DML().toInsert(account1).allowPartialSuccess().identifier('dmlMockId').commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNull(expectedException, 'Expected exception to not be thrown.');

        DML.OperationResult operationResult = result.insertsOf(Account.SObjectType);

        Assert.areEqual(1, operationResult.records().size(), 'Result should contain 1 record.');
        Assert.areEqual(1, operationResult.recordResults().size(), 'Result should contain 1 record result.');
        Assert.areEqual(Account.SObjectType, operationResult.objectType(), 'Result should contain Account object type.');
        Assert.areEqual(DML.OperationType.INSERT_DML, operationResult.operationType(), 'Result should contain insert type.');
        Assert.isFalse(operationResult.recordResults()[0].isSuccess(), 'Result should contain a failed record result.');
        Assert.isTrue(operationResult.hasFailures(), 'Result should have failures.');
    }

    @IsTest
    static void toInsertWithMockingExceptionForSpecificSObjectType() {
        // Setup
        Account account1 = getAccount(1);

        DML.mock('dmlMockId').exceptionOnInsertsFor(Account.SObjectType);

        Exception expectedException = null;

        // Test
        Test.startTest();
        try {
            new DML().toInsert(account1).identifier('dmlMockId').commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
    }

    @IsTest
    static void toInsertWithMockingExceptionForSpecificSObjectTypeWhenAllOrNoneIsSet() {
        // Setup
        Account account1 = getAccount(1);

        DML.mock('dmlMockId').exceptionOnInsertsFor(Account.SObjectType);

        Exception expectedException = null;
        DML.Result result = null;

        // Test
        Test.startTest();
        try {
            result = new DML().toInsert(account1).allowPartialSuccess().identifier('dmlMockId').commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNull(expectedException, 'Expected exception to not be thrown.');

        DML.OperationResult operationResult = result.insertsOf(Account.SObjectType);

        Assert.areEqual(1, operationResult.records().size(), 'Result should contain 1 record.');
        Assert.areEqual(1, operationResult.recordResults().size(), 'Result should contain 1 record result.');
        Assert.areEqual(Account.SObjectType, operationResult.objectType(), 'Result should contain Account object type.');
        Assert.areEqual(DML.OperationType.INSERT_DML, operationResult.operationType(), 'Result should contain insert type.');
        Assert.isFalse(operationResult.recordResults()[0].isSuccess(), 'Result should contain a failed record result.');
        Assert.isTrue(operationResult.hasFailures(), 'Result should have failures.');
    }


    @IsTest
    static void toUpdateSingleRecordWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allUpdates();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        account1.Name = 'Updated Test Account';

        new DML().toUpdate(account1).identifier('dmlMockId').commitWork();

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        // Verify
        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be inserted to the database.');
        Assert.areEqual(1, result.updates().size(), 'Updated operation result should contain 1 result.');
        Assert.areEqual(Account.SObjectType, result.updatesOf(Account.SObjectType).objectType(), 'Updated operation result should contain Account object type.');
        Assert.areEqual(DML.OperationType.UPDATE_DML, result.updatesOf(Account.SObjectType).operationType(), 'Updated operation result should contain update type.');
        Assert.areEqual(1, result.updatesOf(Account.SObjectType).records().size(), 'Updated operation result should contain the updated record.');
        Assert.areEqual(1, result.updatesOf(Account.SObjectType).recordResults().size(), 'Updated operation result should contain the updated record results.');
        Assert.areEqual('Updated Test Account', account1.Name, 'Account should be updated.');
        Assert.isTrue(result.updatesOf(Account.SObjectType).recordResults()[0].isSuccess(), 'Updated operation result should contain a successful record result.');
        Assert.isNotNull(result.updatesOf(Account.SObjectType).recordResults()[0].id(), 'Updated operation result should contain a mocked record Id.');
    }

    @IsTest
    static void toUpdateMultipleRecordsWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        Account account2 = getAccount(2);

        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);
        account2.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allUpdates();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        account1.Name = 'Updated Test Account 1';
        account2.Name = 'Updated Test Account 2';

        new DML().toUpdate(account1).toUpdate(account2).identifier('dmlMockId').commitWork();

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        // Verify
        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be inserted to the database.');
        Assert.areEqual(1, result.updates().size(), 'Updated operation result should contain 1 result.');
        Assert.areEqual(Account.SObjectType, result.updatesOf(Account.SObjectType).objectType(), 'Updated operation result should contain Account object type.');
        Assert.areEqual(DML.OperationType.UPDATE_DML, result.updatesOf(Account.SObjectType).operationType(), 'Updated operation result should contain update type.');
        Assert.areEqual(2, result.updatesOf(Account.SObjectType).records().size(), 'Updated operation result should contain the updated records.');
        Assert.areEqual(2, result.updatesOf(Account.SObjectType).recordResults().size(), 'Updated operation result should contain the updated record results.');
        Assert.isTrue(result.updatesOf(Account.SObjectType).recordResults()[0].isSuccess(), 'Updated operation result should contain a successful record result.');
        Assert.isTrue(result.updatesOf(Account.SObjectType).recordResults()[1].isSuccess(), 'Updated operation result should contain a successful record result.');
        Assert.isNotNull(result.updatesOf(Account.SObjectType).recordResults()[0].id(), 'Updated operation result should contain a mocked record Id.');
        Assert.isNotNull(result.updatesOf(Account.SObjectType).recordResults()[1].id(), 'Updated operation result should contain a mocked record Id.');
        Assert.areEqual('Updated Test Account 1', account1.Name, 'Account 1 should be updated.');
        Assert.areEqual('Updated Test Account 2', account2.Name, 'Account 2 should be updated.');
    }

    @IsTest
    static void toUpdateMultipleRecordTypesWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        Contact contact1 = getContact(1);

        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);
        contact1.Id = DML.randomIdGenerator.get(Contact.SObjectType);

        DML.mock('dmlMockId').allUpdates();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        account1.Name = 'Updated Test Account 1';
        contact1.FirstName = 'Updated Test Contact 1';

        new DML().toUpdate(account1).toUpdate(contact1).identifier('dmlMockId').commitWork();

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        // Verify
        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be inserted to the database.');
        Assert.areEqual(0, [SELECT COUNT() FROM Contact], 'No records should be inserted to the database.');
        Assert.areEqual(2, result.updates().size(), 'Updated operation result should contain 2 results.');
        Assert.areEqual(Account.SObjectType, result.updatesOf(Account.SObjectType).objectType(), 'Updated operation result should contain Account object type.');
        Assert.areEqual(Contact.SObjectType, result.updatesOf(Contact.SObjectType).objectType(), 'Updated operation result should contain Contact object type.');
        Assert.areEqual(DML.OperationType.UPDATE_DML, result.updatesOf(Account.SObjectType).operationType(), 'Updated operation result should contain update type.');
        Assert.areEqual(DML.OperationType.UPDATE_DML, result.updatesOf(Contact.SObjectType).operationType(), 'Updated operation result should contain update type.');
        Assert.areEqual(1, result.updatesOf(Account.SObjectType).records().size(), 'Updated operation result should contain the updated record.');
        Assert.areEqual(1, result.updatesOf(Account.SObjectType).recordResults().size(), 'Updated operation result should contain the updated record results.');
        Assert.areEqual(1, result.updatesOf(Contact.SObjectType).records().size(), 'Updated operation result should contain the updated record.');
        Assert.areEqual(1, result.updatesOf(Contact.SObjectType).recordResults().size(), 'Updated operation result should contain the updated record results.');
        Assert.isTrue(result.updatesOf(Account.SObjectType).recordResults()[0].isSuccess(), 'Updated operation result should contain a successful record result.');
        Assert.isTrue(result.updatesOf(Contact.SObjectType).recordResults()[0].isSuccess(), 'Updated operation result should contain a successful record result.');
        Assert.isNotNull(result.updatesOf(Account.SObjectType).recordResults()[0].id(), 'Updated operation result should contain a mocked record Id.');
        Assert.isNotNull(result.updatesOf(Contact.SObjectType).recordResults()[0].id(), 'Updated operation result should contain a mocked record Id.');
        Assert.areEqual('Updated Test Account 1', account1.Name, 'Account 1 should be updated.');
        Assert.areEqual('Updated Test Contact 1', contact1.FirstName, 'Contact 1 should be updated.');
    }

    @IsTest
    static void toUpdateWithMockingException() {
        // Setup
        Account account1 = getAccount(1);
        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').exceptionOnUpdates();

        Exception expectedException = null;

        // Test
        Test.startTest();
        try {
            new DML().toUpdate(account1).identifier('dmlMockId').commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
    }

    @IsTest
    static void toUpdateWithMockingExceptionWhenAllOrNoneIsSet() {
        // Setup
        Account account1 = getAccount(1);
        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').exceptionOnUpdates();

        Exception expectedException = null;
        DML.Result result = null;

        // Test
        Test.startTest();
        try {
            result = new DML().toUpdate(account1).allowPartialSuccess().identifier('dmlMockId').commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNull(expectedException, 'Expected exception to not be thrown.');

        DML.OperationResult operationResult = result.updatesOf(Account.SObjectType);

        Assert.areEqual(1, operationResult.records().size(), 'Result should contain 1 record.');
        Assert.areEqual(1, operationResult.recordResults().size(), 'Result should contain 1 record result.');
        Assert.areEqual(Account.SObjectType, operationResult.objectType(), 'Result should contain Account object type.');
        Assert.areEqual(DML.OperationType.UPDATE_DML, operationResult.operationType(), 'Result should contain update type.');
        Assert.isFalse(operationResult.recordResults()[0].isSuccess(), 'Result should contain a failed record result.');
        Assert.isTrue(operationResult.hasFailures(), 'Result should have failures.');
    }

    @IsTest
    static void toUpdateWithMockingExceptionForSpecificSObjectType() {
        // Setup
        Account account1 = getAccount(1);
        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').exceptionOnUpdatesFor(Account.SObjectType);

        Exception expectedException = null;

        // Test
        Test.startTest();
        try {
            new DML().toUpdate(account1).identifier('dmlMockId').commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
    }

    @IsTest
    static void toUpdateWithMockingExceptionForSpecificSObjectTypeWhenAllOrNoneIsSet() {
        // Setup
        Account account1 = getAccount(1);
        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').exceptionOnUpdatesFor(Account.SObjectType);

        Exception expectedException = null;
        DML.Result result = null;

        // Test
        Test.startTest();
        try {
            result = new DML().toUpdate(account1).allowPartialSuccess().identifier('dmlMockId').commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNull(expectedException, 'Expected exception to not be thrown.');

        DML.OperationResult operationResult = result.updatesOf(Account.SObjectType);

        Assert.areEqual(1, operationResult.records().size(), 'Result should contain 1 record.');
        Assert.areEqual(1, operationResult.recordResults().size(), 'Result should contain 1 record result.');
        Assert.areEqual(Account.SObjectType, operationResult.objectType(), 'Result should contain Account object type.');
        Assert.areEqual(DML.OperationType.UPDATE_DML, operationResult.operationType(), 'Result should contain update type.');
        Assert.isFalse(operationResult.recordResults()[0].isSuccess(), 'Result should contain a failed record result.');
        Assert.isTrue(operationResult.hasFailures(), 'Result should have failures.');
    }

    @IsTest
    static void toUpdateWithEmptyRecordsWhenMocking() {
        // Setup
        DML.mock('dmlMockId').allUpdates();

        // Test
        Test.startTest();
        Integer dmlStatementsBefore = Limits.getDMLStatements();

        new DML().toUpdate(new List<Account>()).identifier('dmlMockId').commitWork();

        Integer dmlStatementsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be updated in the database.');
        Assert.areEqual(0, dmlStatementsAfter - dmlStatementsBefore, 'No DML statements should be executed.');

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        Assert.areEqual(0, result.inserts().size(), 'Inserted operation result should contain 0 results.');
        Assert.areEqual(0, result.upserts().size(), 'Upserted operation result should contain 0 results.');
        Assert.areEqual(0, result.updates().size(), 'Updated operation result should contain 1 result.');
        Assert.areEqual(0, result.deletes().size(), 'Deleted operation result should contain 0 results.');
        Assert.areEqual(0, result.undeletes().size(), 'Undeleted operation result should contain 0 results.');
        Assert.areEqual(0, result.merges().size(), 'Merged operation result should contain 0 results.');
        Assert.areEqual(0, result.events().size(), 'Published operation result should contain 0 results.');
    }


    @IsTest
    static void toUpsertSingleRecordWhenIdIsNotSpecifiedWithMocking() {
        // Setup
        Account account1 = getAccount(1);

        DML.mock('dmlMockId').allUpserts();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        account1.Name = 'Upserted Test Account';

        new DML().toUpsert(account1).identifier('dmlMockId').commitWork();

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        // Verify
        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be inserted to the database.');
        Assert.areEqual(1, result.upserts().size(), 'Upserted operation result should contain 1 result.');
        Assert.areEqual(Account.SObjectType, result.upsertsOf(Account.SObjectType).objectType(), 'Upserted operation result should contain Account object type.');
        Assert.areEqual(DML.OperationType.UPSERT_DML, result.upsertsOf(Account.SObjectType).operationType(), 'Upserted operation result should contain upsert type.');
        Assert.areEqual(1, result.upsertsOf(Account.SObjectType).records().size(), 'Upserted operation result should contain the upserted records.');
        Assert.areEqual(1, result.upsertsOf(Account.SObjectType).recordResults().size(), 'Upserted operation result should contain the upserted record results.');
        Assert.areEqual('Upserted Test Account', account1.Name, 'Account should be upserted.');
        Assert.isTrue(result.upsertsOf(Account.SObjectType).recordResults()[0].isSuccess(), 'Upserted operation result should contain a successful record result.');
        Assert.isNotNull(result.upsertsOf(Account.SObjectType).recordResults()[0].id(), 'Upserted operation result should contain a mocked record Id.');
        Assert.isNotNull(account1.Id, 'Account should have mocked Id.');
    }

    @IsTest
    static void toUpsertSingleRecordWhenIdIsSpecifiedWithMocking() {
        // Setup
        Account account1 = getAccount(1);

        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allUpserts();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        account1.Name = 'Upserted Test Account';

        new DML().toUpsert(account1).identifier('dmlMockId').commitWork();

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        // Verify
        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be inserted to the database.');
        Assert.areEqual(1, result.upserts().size(), 'Upserted operation result should contain 1 result.');
        Assert.areEqual(Account.SObjectType, result.upsertsOf(Account.SObjectType).objectType(), 'Upserted operation result should contain Account object type.');
        Assert.areEqual(DML.OperationType.UPSERT_DML, result.upsertsOf(Account.SObjectType).operationType(), 'Upserted operation result should contain upsert type.');
        Assert.areEqual(1, result.upsertsOf(Account.SObjectType).records().size(), 'Upserted operation result should contain the upserted records.');
        Assert.areEqual(1, result.upsertsOf(Account.SObjectType).recordResults().size(), 'Upserted operation result should contain the upserted record results.');
        Assert.areEqual('Upserted Test Account', account1.Name, 'Account should be upserted.');
        Assert.isTrue(result.upsertsOf(Account.SObjectType).recordResults()[0].isSuccess(), 'Upserted operation result should contain a successful record result.');
        Assert.isNotNull(result.upsertsOf(Account.SObjectType).recordResults()[0].id(), 'Upserted operation result should contain a mocked record Id.');
        Assert.isNotNull(account1.Id, 'Account should have mocked Id.');
    }

    @IsTest
    static void toUpsertGenericSObjectListWithExternalIdFieldWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        List<SObject> genericRecords = new List<SObject>{ account1 };

        DML.mock('dmlMockId').allUpserts();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();
        new DML().toUpsert(genericRecords, Account.Id).identifier('dmlMockId').commitWork();
        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        // Verify
        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be inserted to the database.');
        Assert.areEqual(1, result.upserts().size(), 'Upserted operation result should contain 1 result.');
        Assert.areEqual(1, result.upsertsOf(Account.SObjectType).records().size(), 'Upserted operation result should contain the upserted records.');
        Assert.areEqual(1, result.upsertsOf(Account.SObjectType).recordResults().size(), 'Upserted operation result should contain the upserted record results.');
        Assert.isTrue(result.upsertsOf(Account.SObjectType).recordResults()[0].isSuccess(), 'Upserted operation result should contain a successful record result.');
    }

    @IsTest
    static void listSObjectOverloadsResolveRuntimeTypeAcrossOperationsWithMocking() {
        // Setup
        Account insertAccount = getAccount(101);
        List<SObject> insertRecords = new List<SObject>{ insertAccount };
        DML.mock('genericInsertMockId').allInserts();

        Account updateAccount = getAccount(102);
        updateAccount.Id = DML.randomIdGenerator.get(Account.SObjectType);
        List<SObject> updateRecords = new List<SObject>{ updateAccount };
        DML.mock('genericUpdateMockId').allUpdates();

        Account deleteAccount = getAccount(103);
        deleteAccount.Id = DML.randomIdGenerator.get(Account.SObjectType);
        List<SObject> deleteRecords = new List<SObject>{ deleteAccount };
        DML.mock('genericDeleteMockId').allDeletes();

        Account hardDeleteAccount = getAccount(104);
        hardDeleteAccount.Id = DML.randomIdGenerator.get(Account.SObjectType);
        List<SObject> hardDeleteRecords = new List<SObject>{ hardDeleteAccount };
        DML.mock('genericHardDeleteMockId').allDeletes();

        Account undeleteAccount = getAccount(105);
        undeleteAccount.Id = DML.randomIdGenerator.get(Account.SObjectType);
        List<SObject> undeleteRecords = new List<SObject>{ undeleteAccount };
        DML.mock('genericUndeleteMockId').allUndeletes();

        // Test
        Test.startTest();
        new DML().toInsert(insertRecords).identifier('genericInsertMockId').commitWork();
        new DML().toUpdate(updateRecords).identifier('genericUpdateMockId').commitWork();
        new DML().toDelete(deleteRecords).identifier('genericDeleteMockId').commitWork();
        new DML().toHardDelete(hardDeleteRecords).identifier('genericHardDeleteMockId').commitWork();
        new DML().toUndelete(undeleteRecords).identifier('genericUndeleteMockId').commitWork();
        Test.stopTest();

        // Verify
        Assert.areEqual(
            1,
            DML.retrieveResultFor('genericInsertMockId').insertsOf(Account.SObjectType).recordResults().size(),
            'Insert result should be keyed by Account SObjectType.'
        );
        Assert.areEqual(
            1,
            DML.retrieveResultFor('genericUpdateMockId').updatesOf(Account.SObjectType).recordResults().size(),
            'Update result should be keyed by Account SObjectType.'
        );
        Assert.areEqual(
            1,
            DML.retrieveResultFor('genericDeleteMockId').deletesOf(Account.SObjectType).recordResults().size(),
            'Delete result should be keyed by Account SObjectType.'
        );
        Assert.areEqual(
            1,
            DML.retrieveResultFor('genericHardDeleteMockId').deletesOf(Account.SObjectType).recordResults().size(),
            'Hard delete result should be keyed by Account SObjectType.'
        );
        Assert.areEqual(
            1,
            DML.retrieveResultFor('genericUndeleteMockId').undeletesOf(Account.SObjectType).recordResults().size(),
            'Undelete result should be keyed by Account SObjectType.'
        );
    }

    @IsTest
    static void listSObjectOverloadsThrowWhenMixedTypesProvided() {
        // Setup
        List<SObject> mixedRecords = new List<SObject>{ getAccount(1), getContact(1) };

        Exception expectedException = null;

        // Test
        Test.startTest();
        try {
            new DML().toUpsert(mixedRecords).identifier('mixedSObjectTypeMockId').commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown for mixed SObject types in one list operation.');
        Assert.isTrue(expectedException.getMessage().contains('Mixed SObject types'), 'Expected mixed SObject type validation message.');
    }

    @IsTest
    static void toUpsertMultipleRecordsWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        Account account2 = getAccount(2);

        DML.mock('dmlMockId').allUpserts();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        account1.Name = 'Upserted Test Account 1';
        account2.Name = 'Upserted Test Account 2';

        new DML().toUpsert(account1).toUpsert(account2).identifier('dmlMockId').commitWork();

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        // Verify
        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be inserted to the database.');
        Assert.areEqual(1, result.upserts().size(), 'Upserted operation result should contain 1 result.');
        Assert.areEqual(Account.SObjectType, result.upsertsOf(Account.SObjectType).objectType(), 'Upserted operation result should contain Account object type.');
        Assert.areEqual(DML.OperationType.UPSERT_DML, result.upsertsOf(Account.SObjectType).operationType(), 'Upserted operation result should contain upsert type.');
        Assert.areEqual(2, result.upsertsOf(Account.SObjectType).records().size(), 'Upserted operation result should contain the upserted records.');
        Assert.areEqual(2, result.upsertsOf(Account.SObjectType).recordResults().size(), 'Upserted operation result should contain the upserted record results.');
        Assert.isTrue(result.upsertsOf(Account.SObjectType).recordResults()[0].isSuccess(), 'Upserted operation result should contain a successful record result.');
        Assert.isTrue(result.upsertsOf(Account.SObjectType).recordResults()[1].isSuccess(), 'Upserted operation result should contain a successful record result.');
        Assert.isNotNull(result.upsertsOf(Account.SObjectType).recordResults()[0].id(), 'Upserted operation result should contain a mocked record Id.');
        Assert.isNotNull(result.upsertsOf(Account.SObjectType).recordResults()[1].id(), 'Upserted operation result should contain a mocked record Id.');
        Assert.areEqual('Upserted Test Account 1', account1.Name, 'Account 1 should be upserted.');
        Assert.areEqual('Upserted Test Account 2', account2.Name, 'Account 2 should be upserted.');
    }

    @IsTest
    static void toUpsertMultipleRecordTypesWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        Contact contact1 = getContact(1);

        DML.mock('dmlMockId').allUpserts();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        account1.Name = 'Upserted Test Account 1';
        contact1.FirstName = 'Upserted Test Contact 1';

        new DML().toUpsert(account1).toUpsert(contact1).identifier('dmlMockId').commitWork();

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        // Verify
        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be inserted to the database.');
        Assert.areEqual(0, [SELECT COUNT() FROM Contact], 'No records should be inserted to the database.');
        Assert.areEqual(2, result.upserts().size(), 'Upserted operation result should contain 2 results.');
        Assert.areEqual(Account.SObjectType, result.upsertsOf(Account.SObjectType).objectType(), 'Upserted operation result should contain Account object type.');
        Assert.areEqual(Contact.SObjectType, result.upsertsOf(Contact.SObjectType).objectType(), 'Upserted operation result should contain Contact object type.');
        Assert.areEqual(DML.OperationType.UPSERT_DML, result.upsertsOf(Account.SObjectType).operationType(), 'Upserted operation result should contain upsert type.');
        Assert.areEqual(DML.OperationType.UPSERT_DML, result.upsertsOf(Contact.SObjectType).operationType(), 'Upserted operation result should contain upsert type.');
        Assert.areEqual(1, result.upsertsOf(Account.SObjectType).records().size(), 'Upserted operation result should contain the upserted record.');
        Assert.areEqual(1, result.upsertsOf(Account.SObjectType).recordResults().size(), 'Upserted operation result should contain the upserted record results.');
        Assert.areEqual(1, result.upsertsOf(Contact.SObjectType).records().size(), 'Upserted operation result should contain the upserted record.');
        Assert.areEqual(1, result.upsertsOf(Contact.SObjectType).recordResults().size(), 'Upserted operation result should contain the upserted record results.');
        Assert.isTrue(result.upsertsOf(Account.SObjectType).recordResults()[0].isSuccess(), 'Upserted operation result should contain a successful record result.');
        Assert.isTrue(result.upsertsOf(Contact.SObjectType).recordResults()[0].isSuccess(), 'Upserted operation result should contain a successful record result.');
        Assert.isNotNull(result.upsertsOf(Account.SObjectType).recordResults()[0].id(), 'Upserted operation result should contain a mocked record Id.');
        Assert.isNotNull(result.upsertsOf(Contact.SObjectType).recordResults()[0].id(), 'Upserted operation result should contain a mocked record Id.');
        Assert.areEqual('Upserted Test Account 1', account1.Name, 'Account 1 should be updated.');
        Assert.areEqual('Upserted Test Contact 1', contact1.FirstName, 'Contact 1 should be updated.');
    }

    @IsTest
    static void toUpsertWithMockingException() {
        // Setup
        Account account1 = getAccount(1);

        DML.mock('dmlMockId').exceptionOnUpserts();

        Exception expectedException = null;

        // Test
        Test.startTest();
        try {
            new DML().toUpsert(account1).identifier('dmlMockId').commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
    }

    @IsTest
    static void toUpsertWithMockingExceptionWhenAllOrNoneIsSet() {
        // Setup
        Account account1 = getAccount(1);

        DML.mock('dmlMockId').exceptionOnUpserts();

        Exception expectedException = null;
        DML.Result result = null;

        // Test
        Test.startTest();
        try {
            result = new DML().toUpsert(account1).allowPartialSuccess().identifier('dmlMockId').commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNull(expectedException, 'Expected exception to not be thrown.');

        DML.OperationResult operationResult = result.upsertsOf(Account.SObjectType);

        Assert.areEqual(1, operationResult.records().size(), 'Result should contain 1 record.');
        Assert.areEqual(1, operationResult.recordResults().size(), 'Result should contain 1 record result.');
        Assert.areEqual(Account.SObjectType, operationResult.objectType(), 'Result should contain Account object type.');
        Assert.areEqual(DML.OperationType.UPSERT_DML, operationResult.operationType(), 'Result should contain upsert type.');
        Assert.isFalse(operationResult.recordResults()[0].isSuccess(), 'Result should contain a failed record result.');
        Assert.isTrue(operationResult.hasFailures(), 'Result should have failures.');
    }

    @IsTest
    static void toUpsertWithMockingExceptionForSpecificSObjectType() {
        // Setup
        Account account1 = getAccount(1);

        DML.mock('dmlMockId').exceptionOnUpsertsFor(Account.SObjectType);

        Exception expectedException = null;

        // Test
        Test.startTest();
        try {
            new DML().toUpsert(account1).identifier('dmlMockId').commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
    }

    @IsTest
    static void toUpsertWithMockingExceptionForSpecificSObjectTypeWhenAllOrNoneIsSet() {
        // Setup
        Account account1 = getAccount(1);

        DML.mock('dmlMockId').exceptionOnUpsertsFor(Account.SObjectType);

        Exception expectedException = null;
        DML.Result result = null;

        // Test
        Test.startTest();
        try {
            result = new DML().toUpsert(account1).allowPartialSuccess().identifier('dmlMockId').commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNull(expectedException, 'Expected exception to not be thrown.');

        DML.OperationResult operationResult = result.upsertsOf(Account.SObjectType);

        Assert.areEqual(1, operationResult.records().size(), 'Result should contain 1 record.');
        Assert.areEqual(1, operationResult.recordResults().size(), 'Result should contain 1 record result.');
        Assert.areEqual(Account.SObjectType, operationResult.objectType(), 'Result should contain Account object type.');
        Assert.areEqual(DML.OperationType.UPSERT_DML, operationResult.operationType(), 'Result should contain upsert type.');
        Assert.isFalse(operationResult.recordResults()[0].isSuccess(), 'Result should contain a failed record result.');
        Assert.isTrue(operationResult.hasFailures(), 'Result should have failures.');
    }

    @IsTest
    static void toUpsertWithEmptyRecordsWhenMocking() {
        // Setup
        DML.mock('dmlMockId').allUpserts();

        // Test
        Test.startTest();
        Integer dmlStatementsBefore = Limits.getDMLStatements();

        new DML().toUpsert(new List<Account>()).identifier('dmlMockId').commitWork();

        Integer dmlStatementsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be upserted in the database.');
        Assert.areEqual(0, dmlStatementsAfter - dmlStatementsBefore, 'No DML statements should be executed.');

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        Assert.areEqual(0, result.inserts().size(), 'Inserted operation result should contain 0 results.');
        Assert.areEqual(0, result.upserts().size(), 'Upserted operation result should contain 0 results.');
        Assert.areEqual(0, result.updates().size(), 'Updated operation result should contain 0 results.');
        Assert.areEqual(0, result.deletes().size(), 'Deleted operation result should contain 0 results.');
        Assert.areEqual(0, result.undeletes().size(), 'Undeleted operation result should contain 0 results.');
        Assert.areEqual(0, result.merges().size(), 'Merged operation result should contain 0 results.');
        Assert.areEqual(0, result.events().size(), 'Published operation result should contain 0 results.');
    }


    @IsTest
    static void toDeleteSingleRecordWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allDeletes();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML().toDelete(account1).identifier('dmlMockId').commitWork();

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        // Verify
        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be inserted to the database.');
        Assert.areEqual(1, result.deletes().size(), 'Deleted operation result should contain 1 result.');
        Assert.areEqual(Account.SObjectType, result.deletesOf(Account.SObjectType).objectType(), 'Deleted operation result should contain Account object type.');
        Assert.areEqual(DML.OperationType.DELETE_DML, result.deletesOf(Account.SObjectType).operationType(), 'Deleted operation result should contain delete type.');
        Assert.areEqual(1, result.deletesOf(Account.SObjectType).records().size(), 'Deleted operation result should contain the deleted record.');
        Assert.areEqual(1, result.deletesOf(Account.SObjectType).recordResults().size(), 'Deleted operation result should contain the deleted record results.');
        Assert.isTrue(result.deletesOf(Account.SObjectType).recordResults()[0].isSuccess(), 'Deleted operation result should contain a successful record result.');
        Assert.isNotNull(result.deletesOf(Account.SObjectType).recordResults()[0].id(), 'Deleted operation result should contain a mocked record Id.');
    }

    @IsTest
    static void toDeleteSingleRecordByIdWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allDeletes();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML().identifier('dmlMockId').toDelete(account1.Id).commitWork();

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        DML.Result result = DML.retrieveResultFor('dmlMockId');

        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be deleted from the database.');
        Assert.isNotNull(account1.Id, 'Account should have mocked Id.');

        DML.OperationResult accountResult = result.deletesOf(Account.SObjectType);

        Assert.areEqual(Account.SObjectType, accountResult.objectType(), 'Deleted operation result should contain Account object type.');
        Assert.areEqual(DML.OperationType.DELETE_DML, accountResult.operationType(), 'Deleted operation result should contain delete type.');
        Assert.areEqual(1, accountResult.records().size(), 'Deleted operation result should contain the deleted record.');
        Assert.areEqual(1, accountResult.recordResults().size(), 'Deleted operation result should contain the deleted record results.');
        Assert.isTrue(accountResult.recordResults()[0].isSuccess(), 'Deleted operation result should contain a successful record result.');
        Assert.isNotNull(accountResult.recordResults()[0].id(), 'Deleted operation result should contain a mocked record Id.');
    }

    @IsTest
    static void toDeleteMultipleRecordsWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        Account account2 = getAccount(2);

        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);
        account2.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allDeletes();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML().toDelete(account1).toDelete(account2).identifier('dmlMockId').commitWork();

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        // Verify
        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be inserted to the database.');
        Assert.areEqual(1, result.deletes().size(), 'Deleted operation result should contain 1 result.');
        Assert.areEqual(Account.SObjectType, result.deletesOf(Account.SObjectType).objectType(), 'Deleted operation result should contain Account object type.');
        Assert.areEqual(DML.OperationType.DELETE_DML, result.deletesOf(Account.SObjectType).operationType(), 'Deleted operation result should contain delete type.');
        Assert.areEqual(2, result.deletesOf(Account.SObjectType).records().size(), 'Deleted operation result should contain the deleted records.');
        Assert.areEqual(2, result.deletesOf(Account.SObjectType).recordResults().size(), 'Deleted operation result should contain the deleted record results.');
        Assert.isTrue(result.deletesOf(Account.SObjectType).recordResults()[0].isSuccess(), 'Deleted operation result should contain a successful record result.');
        Assert.isTrue(result.deletesOf(Account.SObjectType).recordResults()[1].isSuccess(), 'Deleted operation result should contain a successful record result.');
        Assert.isNotNull(result.deletesOf(Account.SObjectType).recordResults()[0].id(), 'Deleted operation result should contain a mocked record Id.');
        Assert.isNotNull(result.deletesOf(Account.SObjectType).recordResults()[1].id(), 'Deleted operation result should contain a mocked record Id.');
    }

    @IsTest
    static void toDeleteMultipleRecordsByIdsWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        Account account2 = getAccount(2);

        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);
        account2.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allDeletes();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML().identifier('dmlMockId').toDelete(new List<Id>{ account1.Id, account2.Id }).commitWork();

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        DML.Result result = DML.retrieveResultFor('dmlMockId');

        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be deleted from the database.');
        Assert.areEqual(1, result.deletes().size(), 'Deleted operation result should contain 1 result.');
        Assert.isNotNull(account1.Id, 'Account 1 should have mocked Id.');
        Assert.isNotNull(account2.Id, 'Account 2 should have mocked Id.');

        DML.OperationResult accountResult = result.deletesOf(Account.SObjectType);

        Assert.areEqual(Account.SObjectType, accountResult.objectType(), 'Deleted operation result should contain Account object type.');
        Assert.areEqual(DML.OperationType.DELETE_DML, accountResult.operationType(), 'Deleted operation result should contain delete type.');
        Assert.areEqual(2, accountResult.records().size(), 'Deleted operation result should contain the deleted records.');
        Assert.areEqual(2, accountResult.recordResults().size(), 'Deleted operation result should contain the deleted record results.');
        Assert.isTrue(accountResult.recordResults()[0].isSuccess(), 'Deleted operation result should contain a successful record result.');
        Assert.isTrue(accountResult.recordResults()[1].isSuccess(), 'Deleted operation result should contain a successful record result.');
        Assert.isNotNull(accountResult.recordResults()[0].id(), 'Deleted operation result should contain a mocked record Id.');
        Assert.isNotNull(accountResult.recordResults()[1].id(), 'Deleted operation result should contain a mocked record Id.');
    }

    @IsTest
    static void toDeleteWithEmptyRecordsWhenMocking() {
        // Setup
        DML.mock('dmlMockId').allDeletes();

        // Test
        Test.startTest();
        Integer dmlStatementsBefore = Limits.getDMLStatements();

        new DML().toDelete(new List<Account>()).identifier('dmlMockId').commitWork();

        Integer dmlStatementsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be deleted from the database.');
        Assert.areEqual(0, dmlStatementsAfter - dmlStatementsBefore, 'No DML statements should be executed.');

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        Assert.areEqual(0, result.inserts().size(), 'Inserted operation result should contain 0 results.');
        Assert.areEqual(0, result.upserts().size(), 'Upserted operation result should contain 0 results.');
        Assert.areEqual(0, result.updates().size(), 'Updated operation result should contain 0 results.');
        Assert.areEqual(0, result.deletes().size(), 'Deleted operation result should contain 1 result.');
        Assert.areEqual(0, result.undeletes().size(), 'Undeleted operation result should contain 0 results.');
        Assert.areEqual(0, result.merges().size(), 'Merged operation result should contain 0 results.');
        Assert.areEqual(0, result.events().size(), 'Published operation result should contain 0 results.');
    }

    @IsTest
    static void toDeleteMultipleRecordTypesWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        Contact contact1 = getContact(1);

        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);
        contact1.Id = DML.randomIdGenerator.get(Contact.SObjectType);

        DML.mock('dmlMockId').allDeletes();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML().toDelete(account1).toDelete(contact1).identifier('dmlMockId').commitWork();

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        // Verify
        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No Account records should exist, because delete was mocked.');
        Assert.areEqual(0, [SELECT COUNT() FROM Contact], 'No Contact records should exist, because delete was mocked.');
        Assert.areEqual(2, result.deletes().size(), 'Deleted operation result should contain 2 results.');
        Assert.areEqual(Account.SObjectType, result.deletesOf(Account.SObjectType).objectType(), 'Deleted operation result should contain Account object type.');
        Assert.areEqual(Contact.SObjectType, result.deletesOf(Contact.SObjectType).objectType(), 'Deleted operation result should contain Contact object type.');
        Assert.areEqual(DML.OperationType.DELETE_DML, result.deletesOf(Account.SObjectType).operationType(), 'Deleted operation result should contain delete type.');
        Assert.areEqual(DML.OperationType.DELETE_DML, result.deletesOf(Contact.SObjectType).operationType(), 'Deleted operation result should contain delete type.');
        Assert.areEqual(1, result.deletesOf(Account.SObjectType).records().size(), 'Deleted operation result should contain the deleted record.');
        Assert.areEqual(1, result.deletesOf(Account.SObjectType).recordResults().size(), 'Deleted operation result should contain the deleted record results.');
        Assert.areEqual(1, result.deletesOf(Contact.SObjectType).records().size(), 'Deleted operation result should contain the deleted record.');
        Assert.areEqual(1, result.deletesOf(Contact.SObjectType).recordResults().size(), 'Deleted operation result should contain the deleted record results.');
        Assert.isTrue(result.deletesOf(Account.SObjectType).recordResults()[0].isSuccess(), 'Deleted operation result should contain a successful record result.');
        Assert.isTrue(result.deletesOf(Contact.SObjectType).recordResults()[0].isSuccess(), 'Deleted operation result should contain a successful record result.');
        Assert.isNotNull(result.deletesOf(Account.SObjectType).recordResults()[0].id(), 'Deleted operation result should contain a mocked record Id.');
        Assert.isNotNull(result.deletesOf(Contact.SObjectType).recordResults()[0].id(), 'Deleted operation result should contain a mocked record Id.');
    }

    @IsTest
    static void toDeleteWithMockingException() {
        // Setup
        Account account1 = getAccount(1);
        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').exceptionOnDeletes();

        Exception expectedException = null;

        // Test
        Test.startTest();
        try {
            new DML().toDelete(account1).identifier('dmlMockId').commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
    }

    @IsTest
    static void toDeleteWithMockingExceptionWhenAllOrNoneIsSet() {
        // Setup
        Account account1 = getAccount(1);
        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').exceptionOnDeletes();

        Exception expectedException = null;
        DML.Result result = null;

        // Test
        Test.startTest();
        try {
            result = new DML().toDelete(account1).allowPartialSuccess().identifier('dmlMockId').commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNull(expectedException, 'Expected exception to not be thrown.');

        DML.OperationResult operationResult = result.deletesOf(Account.SObjectType);

        Assert.areEqual(1, operationResult.records().size(), 'Result should contain 1 record.');
        Assert.areEqual(1, operationResult.recordResults().size(), 'Result should contain 1 record result.');
        Assert.areEqual(Account.SObjectType, operationResult.objectType(), 'Result should contain Account object type.');
        Assert.areEqual(DML.OperationType.DELETE_DML, operationResult.operationType(), 'Result should contain delete type.');
        Assert.isFalse(operationResult.recordResults()[0].isSuccess(), 'Result should contain a failed record result.');
        Assert.isTrue(operationResult.hasFailures(), 'Result should have failures.');
    }

    @IsTest
    static void toDeleteWithMockingExceptionForSpecificSObjectType() {
        // Setup
        Account account1 = getAccount(1);
        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').exceptionOnDeletesFor(Account.SObjectType);

        Exception expectedException = null;

        // Test
        Test.startTest();
        try {
            new DML().toDelete(account1).identifier('dmlMockId').commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
    }

    @IsTest
    static void toDeleteWithMockingExceptionForSpecificSObjectTypeWhenAllOrNoneIsSet() {
        // Setup
        Account account1 = getAccount(1);
        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').exceptionOnDeletesFor(Account.SObjectType);

        Exception expectedException = null;
        DML.Result result = null;

        // Test
        Test.startTest();
        try {
            result = new DML().toDelete(account1).allowPartialSuccess().identifier('dmlMockId').commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNull(expectedException, 'Expected exception to not be thrown.');

        DML.OperationResult operationResult = result.deletesOf(Account.SObjectType);

        Assert.areEqual(1, operationResult.records().size(), 'Result should contain 1 record.');
        Assert.areEqual(1, operationResult.recordResults().size(), 'Result should contain 1 record result.');
        Assert.areEqual(Account.SObjectType, operationResult.objectType(), 'Result should contain Account object type.');
        Assert.areEqual(DML.OperationType.DELETE_DML, operationResult.operationType(), 'Result should contain delete type.');
        Assert.isFalse(operationResult.recordResults()[0].isSuccess(), 'Result should contain a failed record result.');
        Assert.isTrue(operationResult.hasFailures(), 'Result should have failures.');
    }


    @IsTest
    static void toHardDeleteSingleRecordWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allDeletes();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML().toHardDelete(account1).identifier('dmlMockId').commitWork();

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        // Verify
        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be hard deleted from the database.');
        Assert.areEqual(1, result.deletes().size(), 'Deleted operation result should contain 1 result.');
        Assert.areEqual(Account.SObjectType, result.deletesOf(Account.SObjectType).objectType(), 'Deleted operation result should contain Account object type.');
        Assert.areEqual(DML.OperationType.DELETE_DML, result.deletesOf(Account.SObjectType).operationType(), 'Deleted operation result should contain delete type.');
        Assert.areEqual(1, result.deletesOf(Account.SObjectType).records().size(), 'Deleted operation result should contain the deleted record.');
        Assert.areEqual(1, result.deletesOf(Account.SObjectType).recordResults().size(), 'Deleted operation result should contain the deleted record results.');
        Assert.isTrue(result.deletesOf(Account.SObjectType).recordResults()[0].isSuccess(), 'Deleted operation result should contain a successful record result.');
        Assert.isNotNull(result.deletesOf(Account.SObjectType).recordResults()[0].id(), 'Deleted operation result should contain a mocked record Id.');
    }

    @IsTest
    static void toHardDeleteMultipleRecordsWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        Account account2 = getAccount(2);

        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);
        account2.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allDeletes();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML().toHardDelete(account1).toHardDelete(account2).identifier('dmlMockId').commitWork();

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        // Verify
        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be hard deleted from the database.');
        Assert.areEqual(1, result.deletes().size(), 'Deleted operation result should contain 1 result.');
        Assert.areEqual(Account.SObjectType, result.deletesOf(Account.SObjectType).objectType(), 'Deleted operation result should contain Account object type.');
        Assert.areEqual(DML.OperationType.DELETE_DML, result.deletesOf(Account.SObjectType).operationType(), 'Deleted operation result should contain delete type.');
        Assert.areEqual(2, result.deletesOf(Account.SObjectType).records().size(), 'Deleted operation result should contain the deleted records.');
        Assert.areEqual(2, result.deletesOf(Account.SObjectType).recordResults().size(), 'Deleted operation result should contain the deleted record results.');
        Assert.isTrue(result.deletesOf(Account.SObjectType).recordResults()[0].isSuccess(), 'Deleted operation result should contain a successful record result.');
        Assert.isTrue(result.deletesOf(Account.SObjectType).recordResults()[1].isSuccess(), 'Deleted operation result should contain a successful record result.');
        Assert.isNotNull(result.deletesOf(Account.SObjectType).recordResults()[0].id(), 'Deleted operation result should contain a mocked record Id.');
        Assert.isNotNull(result.deletesOf(Account.SObjectType).recordResults()[1].id(), 'Deleted operation result should contain a mocked record Id.');
    }

    @IsTest
    static void toHardDeleteByIdWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allDeletes();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML().identifier('dmlMockId').toHardDelete(account1.Id).commitWork();

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        DML.Result result = DML.retrieveResultFor('dmlMockId');

        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be hard deleted from the database.');
        Assert.isNotNull(account1.Id, 'Account should have mocked Id.');

        DML.OperationResult accountResult = result.deletesOf(Account.SObjectType);

        Assert.areEqual(Account.SObjectType, accountResult.objectType(), 'Deleted operation result should contain Account object type.');
        Assert.areEqual(DML.OperationType.DELETE_DML, accountResult.operationType(), 'Deleted operation result should contain delete type.');
        Assert.areEqual(1, accountResult.records().size(), 'Deleted operation result should contain the deleted record.');
        Assert.areEqual(1, accountResult.recordResults().size(), 'Deleted operation result should contain the deleted record results.');
        Assert.isTrue(accountResult.recordResults()[0].isSuccess(), 'Deleted operation result should contain a successful record result.');
        Assert.isNotNull(accountResult.recordResults()[0].id(), 'Deleted operation result should contain a mocked record Id.');
    }

    @IsTest
    static void toHardDeleteByIdsWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        Account account2 = getAccount(2);

        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);
        account2.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allDeletes();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML().identifier('dmlMockId').toHardDelete(new Set<Id>{ account1.Id, account2.Id }).commitWork();

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        DML.Result result = DML.retrieveResultFor('dmlMockId');

        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be hard deleted from the database.');
        Assert.isNotNull(account1.Id, 'Account 1 should have mocked Id.');
        Assert.isNotNull(account2.Id, 'Account 2 should have mocked Id.');

        DML.OperationResult accountResult = result.deletesOf(Account.SObjectType);

        Assert.areEqual(Account.SObjectType, accountResult.objectType(), 'Deleted operation result should contain Account object type.');
        Assert.areEqual(DML.OperationType.DELETE_DML, accountResult.operationType(), 'Deleted operation result should contain delete type.');
        Assert.areEqual(2, accountResult.records().size(), 'Deleted operation result should contain the deleted records.');
        Assert.areEqual(2, accountResult.recordResults().size(), 'Deleted operation result should contain the deleted record results.');
        Assert.isTrue(accountResult.recordResults()[0].isSuccess(), 'Deleted operation result should contain a successful record result.');
        Assert.isTrue(accountResult.recordResults()[1].isSuccess(), 'Deleted operation result should contain a successful record result.');
        Assert.isNotNull(accountResult.recordResults()[0].id(), 'Deleted operation result should contain a mocked record Id.');
        Assert.isNotNull(accountResult.recordResults()[1].id(), 'Deleted operation result should contain a mocked record Id.');
    }

    @IsTest
    static void toHardDeleteWithMockingException() {
        // Setup
        Account account1 = getAccount(1);
        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').exceptionOnDeletes();

        Exception expectedException = null;

        // Test
        Test.startTest();
        try {
            new DML().toHardDelete(account1).identifier('dmlMockId').commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
    }

    @IsTest
    static void toHardDeleteWithMockingExceptionForSpecificSObjectType() {
        // Setup
        Account account1 = getAccount(1);
        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').exceptionOnDeletesFor(Account.SObjectType);

        Exception expectedException = null;

        // Test
        Test.startTest();
        try {
            new DML().toHardDelete(account1).identifier('dmlMockId').commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
    }

    @IsTest
    static void toHardDeleteWithEmptyRecordsWhenMocking() {
        // Setup
        DML.mock('dmlMockId').allDeletes();

        // Test
        Test.startTest();
        Integer dmlStatementsBefore = Limits.getDMLStatements();

        new DML().toHardDelete(new List<Account>()).identifier('dmlMockId').commitWork();

        Integer dmlStatementsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be deleted from the database.');
        Assert.areEqual(0, dmlStatementsAfter - dmlStatementsBefore, 'No DML statements should be executed.');

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        Assert.areEqual(0, result.inserts().size(), 'Inserted operation result should contain 0 results.');
        Assert.areEqual(0, result.upserts().size(), 'Upserted operation result should contain 0 results.');
        Assert.areEqual(0, result.updates().size(), 'Updated operation result should contain 0 results.');
        Assert.areEqual(0, result.deletes().size(), 'Deleted operation result should contain 0 results.');
        Assert.areEqual(0, result.undeletes().size(), 'Undeleted operation result should contain 0 results.');
        Assert.areEqual(0, result.merges().size(), 'Merged operation result should contain 0 results.');
        Assert.areEqual(0, result.events().size(), 'Published operation result should contain 0 results.');
    }


    @IsTest
    static void toUndeleteSingleRecordWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allUndeletes();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();
        new DML().toUndelete(account1).identifier('dmlMockId').commitWork();
        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        // Verify
        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be inserted to the database.');
        Assert.areEqual(1, result.undeletes().size(), 'Undeleted operation result should contain 1 result.');
        Assert.areEqual(Account.SObjectType, result.deletesOf(Account.SObjectType).objectType(), 'Deleted operation result should contain Account object type.');
        Assert.areEqual(DML.OperationType.UNDELETE_DML, result.undeletesOf(Account.SObjectType).operationType(), 'Undeleted operation result should contain undelete type.');
        Assert.areEqual(1, result.undeletesOf(Account.SObjectType).records().size(), 'Undeleted operation result should contain the undeleted record.');
        Assert.areEqual(1, result.undeletesOf(Account.SObjectType).recordResults().size(), 'Undeleted operation result should contain the undeleted record results.');
        Assert.isTrue(result.undeletesOf(Account.SObjectType).recordResults()[0].isSuccess(), 'Undeleted operation result should contain a successful record result.');
        Assert.isNotNull(result.undeletesOf(Account.SObjectType).recordResults()[0].id(), 'Undeleted operation result should contain a mocked record Id.');
    }

    @IsTest
    static void toUndeleteMultipleRecordsWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        Account account2 = getAccount(2);

        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);
        account2.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allUndeletes();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();
        new DML().toUndelete(account1).toUndelete(account2).identifier('dmlMockId').commitWork();
        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        // Verify
        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be inserted to the database.');
        Assert.areEqual(1, result.undeletes().size(), 'Undeleted operation result should contain 1 result.');
        Assert.areEqual(Account.SObjectType, result.undeletesOf(Account.SObjectType).objectType(), 'Undeleted operation result should contain Account object type.');
        Assert.areEqual(DML.OperationType.UNDELETE_DML, result.undeletesOf(Account.SObjectType).operationType(), 'Undeleted operation result should contain undelete type.');
        Assert.areEqual(2, result.undeletesOf(Account.SObjectType).records().size(), 'Undeleted operation result should contain the undeleted records.');
        Assert.areEqual(2, result.undeletesOf(Account.SObjectType).recordResults().size(), 'Undeleted operation result should contain the undeleted record results.');
        Assert.isTrue(result.undeletesOf(Account.SObjectType).recordResults()[0].isSuccess(), 'Undeleted operation result should contain a successful record result.');
        Assert.isTrue(result.undeletesOf(Account.SObjectType).recordResults()[1].isSuccess(), 'Undeleted operation result should contain a successful record result.');
        Assert.isNotNull(result.undeletesOf(Account.SObjectType).recordResults()[0].id(), 'Undeleted operation result should contain a mocked record Id.');
        Assert.isNotNull(result.undeletesOf(Account.SObjectType).recordResults()[1].id(), 'Undeleted operation result should contain a mocked record Id.');
    }

    @IsTest
    static void toUndeleteByIdWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allUndeletes();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML().identifier('dmlMockId').toUndelete(account1.Id).commitWork();

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        DML.Result result = DML.retrieveResultFor('dmlMockId');

        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be undeleted in the database.');
        Assert.isNotNull(account1.Id, 'Account should have mocked Id.');

        DML.OperationResult accountResult = result.undeletesOf(Account.SObjectType);

        Assert.areEqual(Account.SObjectType, accountResult.objectType(), 'Undeleted operation result should contain Account object type.');
        Assert.areEqual(DML.OperationType.UNDELETE_DML, accountResult.operationType(), 'Undeleted operation result should contain undelete type.');
        Assert.areEqual(1, accountResult.records().size(), 'Undeleted operation result should contain the undeleted record.');
        Assert.areEqual(1, accountResult.recordResults().size(), 'Undeleted operation result should contain the undeleted record results.');
        Assert.isTrue(accountResult.recordResults()[0].isSuccess(), 'Undeleted operation result should contain a successful record result.');
        Assert.isNotNull(accountResult.recordResults()[0].id(), 'Undeleted operation result should contain a mocked record Id.');
    }

    @IsTest
    static void toUndeleteByIdsWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        Account account2 = getAccount(2);

        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);
        account2.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allUndeletes();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML().identifier('dmlMockId').toUndelete(new List<Id>{ account1.Id, account2.Id }).commitWork();

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        DML.Result result = DML.retrieveResultFor('dmlMockId');

        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be undeleted in the database.');
        Assert.isNotNull(account1.Id, 'Account 1 should have mocked Id.');
        Assert.isNotNull(account2.Id, 'Account 2 should have mocked Id.');

        DML.OperationResult accountResult = result.undeletesOf(Account.SObjectType);

        Assert.areEqual(Account.SObjectType, accountResult.objectType(), 'Undeleted operation result should contain Account object type.');
        Assert.areEqual(DML.OperationType.UNDELETE_DML, accountResult.operationType(), 'Undeleted operation result should contain undelete type.');
        Assert.areEqual(2, accountResult.records().size(), 'Undeleted operation result should contain the undeleted records.');
        Assert.areEqual(2, accountResult.recordResults().size(), 'Undeleted operation result should contain the undeleted record results.');
        Assert.isTrue(accountResult.recordResults()[0].isSuccess(), 'Undeleted operation result should contain a successful record result.');
        Assert.isTrue(accountResult.recordResults()[1].isSuccess(), 'Undeleted operation result should contain a successful record result.');
        Assert.isNotNull(accountResult.recordResults()[0].id(), 'Undeleted operation result should contain a mocked record Id.');
        Assert.isNotNull(accountResult.recordResults()[1].id(), 'Undeleted operation result should contain a mocked record Id.');
    }

    @IsTest
    static void toUndeleteMultipleRecordTypesWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        Contact contact1 = getContact(1);

        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);
        contact1.Id = DML.randomIdGenerator.get(Contact.SObjectType);

        DML.mock('dmlMockId').allUndeletes();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();
        new DML().toUndelete(account1).toUndelete(contact1).identifier('dmlMockId').commitWork();
        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        // Verify
        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No Account records should exist, because undelete was mocked.');
        Assert.areEqual(0, [SELECT COUNT() FROM Contact], 'No Contact records should exist, because undelete was mocked.');
        Assert.areEqual(2, result.undeletes().size(), 'Undeleted operation result should contain 2 results.');
        Assert.areEqual(Account.SObjectType, result.undeletesOf(Account.SObjectType).objectType(), 'Undeleted operation result should contain Account object type.');
        Assert.areEqual(Contact.SObjectType, result.undeletesOf(Contact.SObjectType).objectType(), 'Undeleted operation result should contain Contact object type.');
        Assert.areEqual(DML.OperationType.UNDELETE_DML, result.undeletesOf(Account.SObjectType).operationType(), 'Undeleted operation result should contain undelete type.');
        Assert.areEqual(DML.OperationType.UNDELETE_DML, result.undeletesOf(Contact.SObjectType).operationType(), 'Undeleted operation result should contain undelete type.');
        Assert.areEqual(1, result.undeletesOf(Account.SObjectType).records().size(), 'Undeleted operation result should contain the undeleted record.');
        Assert.areEqual(1, result.undeletesOf(Account.SObjectType).recordResults().size(), 'Undeleted operation result should contain the undeleted record results.');
        Assert.areEqual(1, result.undeletesOf(Contact.SObjectType).records().size(), 'Undeleted operation result should contain the undeleted record.');
        Assert.areEqual(1, result.undeletesOf(Contact.SObjectType).recordResults().size(), 'Undeleted operation result should contain the undeleted record results.');
        Assert.isTrue(result.undeletesOf(Account.SObjectType).recordResults()[0].isSuccess(), 'Undeleted operation result should contain a successful record result.');
        Assert.isTrue(result.undeletesOf(Contact.SObjectType).recordResults()[0].isSuccess(), 'Undeleted operation result should contain a successful record result.');
        Assert.isNotNull(result.undeletesOf(Account.SObjectType).recordResults()[0].id(), 'Undeleted operation result should contain a mocked record Id.');
        Assert.isNotNull(result.undeletesOf(Contact.SObjectType).recordResults()[0].id(), 'Undeleted operation result should contain a mocked record Id.');
    }

    @IsTest
    static void toUndeleteWithMockingException() {
        // Setup
        Account account1 = getAccount(1);
        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').exceptionOnUndeletes();

        Exception expectedException = null;

        // Test
        Test.startTest();
        try {
            new DML().toUndelete(account1).identifier('dmlMockId').commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
    }

    @IsTest
    static void toUndeleteWithMockingExceptionWhenAllOrNoneIsSet() {
        // Setup
        Account account1 = getAccount(1);
        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').exceptionOnUndeletes();

        Exception expectedException = null;
        DML.Result result = null;

        // Test
        Test.startTest();
        try {
            result = new DML().toUndelete(account1).allowPartialSuccess().identifier('dmlMockId').commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNull(expectedException, 'Expected exception to not be thrown.');

        DML.OperationResult operationResult = result.undeletesOf(Account.SObjectType);

        Assert.areEqual(1, operationResult.records().size(), 'Result should contain 1 record.');
        Assert.areEqual(1, operationResult.recordResults().size(), 'Result should contain 1 record result.');
        Assert.areEqual(Account.SObjectType, operationResult.objectType(), 'Result should contain Account object type.');
        Assert.areEqual(DML.OperationType.UNDELETE_DML, operationResult.operationType(), 'Result should contain undelete type.');
        Assert.isFalse(operationResult.recordResults()[0].isSuccess(), 'Result should contain a failed record result.');
        Assert.isTrue(operationResult.hasFailures(), 'Result should have failures.');
    }

    @IsTest
    static void toUndeleteWithMockingExceptionForSpecificSObjectType() {
        // Setup
        Account account1 = getAccount(1);
        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').exceptionOnUndeletesFor(Account.SObjectType);

        Exception expectedException = null;

        // Test
        Test.startTest();
        try {
            new DML().toUndelete(account1).identifier('dmlMockId').commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
    }

    @IsTest
    static void toUndeleteWithMockingExceptionForSpecificSObjectTypeWhenAllOrNoneIsSet() {
        // Setup
        Account account1 = getAccount(1);
        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').exceptionOnUndeletesFor(Account.SObjectType);

        Exception expectedException = null;
        DML.Result result = null;

        // Test
        Test.startTest();
        try {
            result = new DML().toUndelete(account1).allowPartialSuccess().identifier('dmlMockId').commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNull(expectedException, 'Expected exception to not be thrown.');

        DML.OperationResult operationResult = result.undeletesOf(Account.SObjectType);

        Assert.areEqual(1, operationResult.records().size(), 'Result should contain 1 record.');
        Assert.areEqual(1, operationResult.recordResults().size(), 'Result should contain 1 record result.');
        Assert.areEqual(Account.SObjectType, operationResult.objectType(), 'Result should contain Account object type.');
        Assert.areEqual(DML.OperationType.UNDELETE_DML, operationResult.operationType(), 'Result should contain undelete type.');
        Assert.isFalse(operationResult.recordResults()[0].isSuccess(), 'Result should contain a failed record result.');
        Assert.isTrue(operationResult.hasFailures(), 'Result should have failures.');
    }

    @IsTest
    static void toUndeleteWithEmptyRecordsWhenMocking() {
        // Setup
        DML.mock('dmlMockId').allUndeletes();

        // Test
        Test.startTest();
        Integer dmlStatementsBefore = Limits.getDMLStatements();

        new DML().toUndelete(new List<Account>()).identifier('dmlMockId').commitWork();

        Integer dmlStatementsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be undeleted in the database.');
        Assert.areEqual(0, dmlStatementsAfter - dmlStatementsBefore, 'No DML statements should be executed.');

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        Assert.areEqual(0, result.inserts().size(), 'Inserted operation result should contain 0 results.');
        Assert.areEqual(0, result.upserts().size(), 'Upserted operation result should contain 0 results.');
        Assert.areEqual(0, result.updates().size(), 'Updated operation result should contain 0 results.');
        Assert.areEqual(0, result.deletes().size(), 'Deleted operation result should contain 0 results.');
        Assert.areEqual(0, result.undeletes().size(), 'Undeleted operation result should contain 0 results.');
        Assert.areEqual(0, result.merges().size(), 'Merged operation result should contain 0 results.');
        Assert.areEqual(0, result.events().size(), 'Published operation result should contain 0 results.');
    }


    @IsTest
    static void toMergeSingleRecordWithMocking() {
        // Setup
        Account masterAccount = getAccount(1);
        Account duplicateAccount = getAccount(2);

        masterAccount.Id = DML.randomIdGenerator.get(Account.SObjectType);
        duplicateAccount.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allMerges();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();
        new DML().toMerge(masterAccount, duplicateAccount).identifier('dmlMockId').commitWork();
        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        // Verify
        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be in the database.');
        Assert.areEqual(1, result.merges().size(), 'Merged operation result should contain 1 result.');
        Assert.areEqual(Account.SObjectType, result.mergesOf(Account.SObjectType).objectType(), 'Merged operation result should contain Account object type.');
        Assert.areEqual(DML.OperationType.MERGE_DML, result.mergesOf(Account.SObjectType).operationType(), 'Merged operation result should contain merge type.');
        Assert.areEqual(1, result.mergesOf(Account.SObjectType).records().size(), 'Merged operation result should contain the merged record.');
        Assert.areEqual(1, result.mergesOf(Account.SObjectType).recordResults().size(), 'Merged operation result should contain the merged record results.');
        Assert.isTrue(result.mergesOf(Account.SObjectType).recordResults()[0].isSuccess(), 'Merged operation result should contain a successful record result.');
        Assert.isNotNull(result.mergesOf(Account.SObjectType).recordResults()[0].id(), 'Merged operation result should contain a mocked record Id.');
    }

    @IsTest
    static void toMergeMultipleRecordTypesWithMocking() {
        // Setup
        Account masterAccount = getAccount(1);
        Account duplicateAccount = getAccount(2);
        Lead masterLead = getLead(1);
        Lead duplicateLead = getLead(2);

        masterAccount.Id = DML.randomIdGenerator.get(Account.SObjectType);
        duplicateAccount.Id = DML.randomIdGenerator.get(Account.SObjectType);
        masterLead.Id = DML.randomIdGenerator.get(Lead.SObjectType);
        duplicateLead.Id = DML.randomIdGenerator.get(Lead.SObjectType);

        DML.mock('dmlMockId').allMerges();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();
        new DML().toMerge(masterAccount, duplicateAccount).toMerge(masterLead, duplicateLead).identifier('dmlMockId').commitWork();
        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        // Verify
        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No Account records should be in the database.');
        Assert.areEqual(0, [SELECT COUNT() FROM Lead], 'No Lead records should be in the database.');
        Assert.areEqual(2, result.merges().size(), 'Merged operation result should contain 2 results.');
        Assert.areEqual(Account.SObjectType, result.mergesOf(Account.SObjectType).objectType(), 'Merged operation result should contain Account object type.');
        Assert.areEqual(Lead.SObjectType, result.mergesOf(Lead.SObjectType).objectType(), 'Merged operation result should contain Lead object type.');
        Assert.areEqual(DML.OperationType.MERGE_DML, result.mergesOf(Account.SObjectType).operationType(), 'Merged operation result should contain merge type.');
        Assert.areEqual(DML.OperationType.MERGE_DML, result.mergesOf(Lead.SObjectType).operationType(), 'Merged operation result should contain merge type.');
        Assert.areEqual(1, result.mergesOf(Account.SObjectType).records().size(), 'Merged operation result should contain the merged record.');
        Assert.areEqual(1, result.mergesOf(Account.SObjectType).recordResults().size(), 'Merged operation result should contain the merged record results.');
        Assert.areEqual(1, result.mergesOf(Lead.SObjectType).records().size(), 'Merged operation result should contain the merged record.');
        Assert.areEqual(1, result.mergesOf(Lead.SObjectType).recordResults().size(), 'Merged operation result should contain the merged record results.');
        Assert.isTrue(result.mergesOf(Account.SObjectType).recordResults()[0].isSuccess(), 'Merged operation result should contain a successful record result.');
        Assert.isTrue(result.mergesOf(Lead.SObjectType).recordResults()[0].isSuccess(), 'Merged operation result should contain a successful record result.');
    }

    @IsTest
    static void toMergeWithMockingException() {
        // Setup
        Account masterAccount = getAccount(1);
        Account duplicateAccount = getAccount(2);

        masterAccount.Id = DML.randomIdGenerator.get(Account.SObjectType);
        duplicateAccount.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').exceptionOnMerges();

        Exception expectedException = null;

        // Test
        Test.startTest();
        try {
            new DML().toMerge(masterAccount, duplicateAccount).identifier('dmlMockId').commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
    }

    @IsTest
    static void toMergeWithMockingExceptionWhenAllOrNoneIsSet() {
        // Setup
        Account masterAccount = getAccount(1);
        Account duplicateAccount = getAccount(2);

        masterAccount.Id = DML.randomIdGenerator.get(Account.SObjectType);
        duplicateAccount.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').exceptionOnMerges();

        Exception expectedException = null;
        DML.Result result = null;

        // Test
        Test.startTest();
        try {
            result = new DML().toMerge(masterAccount, duplicateAccount).allowPartialSuccess().identifier('dmlMockId').commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNull(expectedException, 'Expected exception to not be thrown.');

        DML.OperationResult operationResult = result.mergesOf(Account.SObjectType);

        Assert.areEqual(1, operationResult.records().size(), 'Result should contain 1 record.');
        Assert.areEqual(1, operationResult.recordResults().size(), 'Result should contain 1 record result.');
        Assert.areEqual(Account.SObjectType, operationResult.objectType(), 'Result should contain Account object type.');
        Assert.areEqual(DML.OperationType.MERGE_DML, operationResult.operationType(), 'Result should contain merge type.');
        Assert.isFalse(operationResult.recordResults()[0].isSuccess(), 'Result should contain a failed record result.');
        Assert.isTrue(operationResult.hasFailures(), 'Result should have failures.');
    }

    @IsTest
    static void toMergeWithMockingExceptionForSpecificSObjectType() {
        // Setup
        Account masterAccount = getAccount(1);
        Account duplicateAccount = getAccount(2);

        masterAccount.Id = DML.randomIdGenerator.get(Account.SObjectType);
        duplicateAccount.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').exceptionOnMergesFor(Account.SObjectType);

        Exception expectedException = null;

        // Test
        Test.startTest();
        try {
            new DML().toMerge(masterAccount, duplicateAccount).identifier('dmlMockId').commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
    }

    @IsTest
    static void toMergeWithMockingExceptionForSpecificSObjectTypeWhenAllOrNoneIsSet() {
        // Setup
        Account masterAccount = getAccount(1);
        Account duplicateAccount = getAccount(2);

        masterAccount.Id = DML.randomIdGenerator.get(Account.SObjectType);
        duplicateAccount.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').exceptionOnMergesFor(Account.SObjectType);

        Exception expectedException = null;
        DML.Result result = null;

        // Test
        Test.startTest();
        try {
            result = new DML().toMerge(masterAccount, duplicateAccount).allowPartialSuccess().identifier('dmlMockId').commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNull(expectedException, 'Expected exception to not be thrown.');

        DML.OperationResult operationResult = result.mergesOf(Account.SObjectType);

        Assert.areEqual(1, operationResult.records().size(), 'Result should contain 1 record.');
        Assert.areEqual(1, operationResult.recordResults().size(), 'Result should contain 1 record result.');
        Assert.areEqual(Account.SObjectType, operationResult.objectType(), 'Result should contain Account object type.');
        Assert.areEqual(DML.OperationType.MERGE_DML, operationResult.operationType(), 'Result should contain merge type.');
        Assert.isFalse(operationResult.recordResults()[0].isSuccess(), 'Result should contain a failed record result.');
        Assert.isTrue(operationResult.hasFailures(), 'Result should have failures.');
    }

    @IsTest
    static void toMergeWithEmptyRecordsWhenMocking() {
        // Setup
        Account masterAccount = getAccount(1);
        masterAccount.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allMerges();

        // Test
        Test.startTest();
        Exception expectedException = null;

        try {
            new DML().toMerge(masterAccount, new List<Account>()).identifier('dmlMockId').commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify);
        Assert.isNull(expectedException, 'Expected exception to not be thrown.');
    }


    @IsTest
    static void toPublishSingleRecordWithMocking() {
        // Setup
        FlowOrchestrationEvent event = new FlowOrchestrationEvent();

        DML.mock('dmlMockId').allPublishes();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();
        new DML().toPublish(event).identifier('dmlMockId').commitWork();
        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        // Verify
        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(1, result.events().size(), 'Published operation result should contain 1 result.');
        Assert.areEqual(
            FlowOrchestrationEvent.SObjectType,
            result.eventsOf(FlowOrchestrationEvent.SObjectType).objectType(),
            'Published operation result should contain FlowOrchestrationEvent object type.'
        );
        Assert.areEqual(
            DML.OperationType.PUBLISH_DML,
            result.eventsOf(FlowOrchestrationEvent.SObjectType).operationType(),
            'Published operation result should contain publish type.'
        );
        Assert.areEqual(1, result.eventsOf(FlowOrchestrationEvent.SObjectType).records().size(), 'Published operation result should contain the published record.');
        Assert.areEqual(1, result.eventsOf(FlowOrchestrationEvent.SObjectType).recordResults().size(), 'Published operation result should contain the published record results.');
        Assert.isTrue(result.eventsOf(FlowOrchestrationEvent.SObjectType).recordResults()[0].isSuccess(), 'Published operation result should contain a successful record result.');
        Assert.isNotNull(result.eventsOf(FlowOrchestrationEvent.SObjectType).recordResults()[0].id(), 'Published operation result should contain a mocked record Id.');
    }

    @IsTest
    static void toPublishSingleRecordWithMockingSpecificSObjectType() {
        // Setup
        FlowOrchestrationEvent event = new FlowOrchestrationEvent();

        DML.mock('dmlMockId').publishesFor(FlowOrchestrationEvent.SObjectType);

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();
        new DML().toPublish(event).identifier('dmlMockId').commitWork();
        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        // Verify
        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(1, result.events().size(), 'Published operation result should contain 1 result.');
        Assert.areEqual(
            FlowOrchestrationEvent.SObjectType,
            result.eventsOf(FlowOrchestrationEvent.SObjectType).objectType(),
            'Published operation result should contain FlowOrchestrationEvent object type.'
        );
        Assert.areEqual(
            DML.OperationType.PUBLISH_DML,
            result.eventsOf(FlowOrchestrationEvent.SObjectType).operationType(),
            'Published operation result should contain publish type.'
        );
        Assert.areEqual(1, result.eventsOf(FlowOrchestrationEvent.SObjectType).records().size(), 'Published operation result should contain the published record.');
        Assert.areEqual(1, result.eventsOf(FlowOrchestrationEvent.SObjectType).recordResults().size(), 'Published operation result should contain the published record results.');
        Assert.isTrue(result.eventsOf(FlowOrchestrationEvent.SObjectType).recordResults()[0].isSuccess(), 'Published operation result should contain a successful record result.');
        Assert.isNotNull(result.eventsOf(FlowOrchestrationEvent.SObjectType).recordResults()[0].id(), 'Published operation result should contain a mocked record Id.');
    }

    @IsTest
    static void toPublishMultipleRecordsWithMocking() {
        // Setup
        FlowOrchestrationEvent event1 = new FlowOrchestrationEvent();
        FlowOrchestrationEvent event2 = new FlowOrchestrationEvent();

        DML.mock('dmlMockId').allPublishes();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();
        new DML().toPublish(event1).toPublish(event2).identifier('dmlMockId').commitWork();
        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        // Verify
        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(1, result.events().size(), 'Published operation result should contain 1 result.');
        Assert.areEqual(
            FlowOrchestrationEvent.SObjectType,
            result.eventsOf(FlowOrchestrationEvent.SObjectType).objectType(),
            'Published operation result should contain FlowOrchestrationEvent object type.'
        );
        Assert.areEqual(
            DML.OperationType.PUBLISH_DML,
            result.eventsOf(FlowOrchestrationEvent.SObjectType).operationType(),
            'Published operation result should contain publish type.'
        );
        Assert.areEqual(2, result.eventsOf(FlowOrchestrationEvent.SObjectType).records().size(), 'Published operation result should contain the published records.');
        Assert.areEqual(2, result.eventsOf(FlowOrchestrationEvent.SObjectType).recordResults().size(), 'Published operation result should contain the published record results.');
        Assert.isTrue(result.eventsOf(FlowOrchestrationEvent.SObjectType).recordResults()[0].isSuccess(), 'Published operation result should contain a successful record result.');
        Assert.isTrue(result.eventsOf(FlowOrchestrationEvent.SObjectType).recordResults()[1].isSuccess(), 'Published operation result should contain a successful record result.');
        Assert.isNotNull(result.eventsOf(FlowOrchestrationEvent.SObjectType).recordResults()[0].id(), 'Published operation result should contain a mocked record Id.');
        Assert.isNotNull(result.eventsOf(FlowOrchestrationEvent.SObjectType).recordResults()[1].id(), 'Published operation result should contain a mocked record Id.');
    }

    @IsTest
    static void toPublishWithMockingException() {
        // Setup
        FlowOrchestrationEvent event = new FlowOrchestrationEvent();

        DML.mock('dmlMockId').exceptionOnPublishes();

        Exception expectedException = null;

        // Test
        Test.startTest();
        try {
            new DML().toPublish(event).identifier('dmlMockId').commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
    }

    @IsTest
    static void toPublishWithMockingExceptionWhenAllOrNoneIsSet() {
        // Setup
        FlowOrchestrationEvent event = new FlowOrchestrationEvent();

        DML.mock('dmlMockId').exceptionOnPublishes();

        Exception expectedException = null;
        DML.Result result = null;

        // Test
        Test.startTest();
        try {
            result = new DML().toPublish(event).allowPartialSuccess().identifier('dmlMockId').commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNull(expectedException, 'Expected exception to not be thrown.');

        DML.OperationResult operationResult = result.eventsOf(FlowOrchestrationEvent.SObjectType);

        Assert.areEqual(1, operationResult.records().size(), 'Result should contain 1 record.');
        Assert.areEqual(1, operationResult.recordResults().size(), 'Result should contain 1 record result.');
        Assert.areEqual(FlowOrchestrationEvent.SObjectType, operationResult.objectType(), 'Result should contain FlowOrchestrationEvent object type.');
        Assert.areEqual(DML.OperationType.PUBLISH_DML, operationResult.operationType(), 'Result should contain publish type.');
        Assert.isFalse(operationResult.recordResults()[0].isSuccess(), 'Result should contain a failed record result.');
        Assert.isTrue(operationResult.hasFailures(), 'Result should have failures.');
    }

    @IsTest
    static void toPublishWithMockingExceptionForSpecificSObjectType() {
        // Setup
        FlowOrchestrationEvent event = new FlowOrchestrationEvent();

        DML.mock('dmlMockId').exceptionOnPublishesFor(FlowOrchestrationEvent.SObjectType);

        Exception expectedException = null;

        // Test
        Test.startTest();
        try {
            new DML().toPublish(event).identifier('dmlMockId').commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
    }

    @IsTest
    static void toPublishWithMockingExceptionForSpecificSObjectTypeWhenAllOrNoneIsSet() {
        // Setup
        FlowOrchestrationEvent event = new FlowOrchestrationEvent();

        DML.mock('dmlMockId').exceptionOnPublishesFor(FlowOrchestrationEvent.SObjectType);

        Exception expectedException = null;
        DML.Result result = null;

        // Test
        Test.startTest();
        try {
            result = new DML().toPublish(event).allowPartialSuccess().identifier('dmlMockId').commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNull(expectedException, 'Expected exception to not be thrown.');

        DML.OperationResult operationResult = result.eventsOf(FlowOrchestrationEvent.SObjectType);

        Assert.areEqual(1, operationResult.records().size(), 'Result should contain 1 record.');
        Assert.areEqual(1, operationResult.recordResults().size(), 'Result should contain 1 record result.');
        Assert.areEqual(FlowOrchestrationEvent.SObjectType, operationResult.objectType(), 'Result should contain FlowOrchestrationEvent object type.');
        Assert.areEqual(DML.OperationType.PUBLISH_DML, operationResult.operationType(), 'Result should contain publish type.');
        Assert.isFalse(operationResult.recordResults()[0].isSuccess(), 'Result should contain a failed record result.');
        Assert.isTrue(operationResult.hasFailures(), 'Result should have failures.');
    }

    @IsTest
    static void toPublishWithEmptyRecordsWhenMocking() {
        // Setup
        DML.mock('dmlMockId').allPublishes();

        // Test
        Test.startTest();
        Integer dmlStatementsBefore = Limits.getDMLStatements();

        new DML().toPublish(new List<FlowOrchestrationEvent>()).identifier('dmlMockId').commitWork();

        Integer dmlStatementsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        Assert.areEqual(0, dmlStatementsAfter - dmlStatementsBefore, 'No DML statements should be executed.');

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        Assert.areEqual(0, result.inserts().size(), 'Inserted operation result should contain 0 results.');
        Assert.areEqual(0, result.upserts().size(), 'Upserted operation result should contain 0 results.');
        Assert.areEqual(0, result.updates().size(), 'Updated operation result should contain 0 results.');
        Assert.areEqual(0, result.deletes().size(), 'Deleted operation result should contain 0 results.');
        Assert.areEqual(0, result.undeletes().size(), 'Undeleted operation result should contain 0 results.');
        Assert.areEqual(0, result.merges().size(), 'Merged operation result should contain 0 results.');
        Assert.areEqual(0, result.events().size(), 'Published operation result should contain 1 result.');
    }


    @IsTest
    static void toInsertImmediatelySingleRecordWithMocking() {
        // Setup
        Account account1 = getAccount(1);

        DML.mock('dmlMockId').allInserts();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML().identifier('dmlMockId').insertImmediately(account1);

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        DML.Result result = DML.retrieveResultFor('dmlMockId');

        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be inserted to the database.');
        Assert.isNotNull(account1.Id, 'Account should have mocked Id.');

        DML.OperationResult accountResult = result.insertsOf(Account.SObjectType);

        Assert.areEqual(Account.SObjectType, accountResult.objectType(), 'Inserted operation result should contain Account object type.');
        Assert.areEqual(DML.OperationType.INSERT_DML, accountResult.operationType(), 'Inserted operation result should contain insert type.');
        Assert.areEqual(1, accountResult.records().size(), 'Inserted operation result should contain the inserted record.');
        Assert.areEqual(1, accountResult.recordResults().size(), 'Inserted operation result should contain the inserted record results.');
        Assert.isTrue(accountResult.recordResults()[0].isSuccess(), 'Inserted operation result should contain a successful record result.');
        Assert.isNotNull(accountResult.recordResults()[0].id(), 'Inserted operation result should contain a mocked record Id.');
    }

    @IsTest
    static void toInsertImmediatelyMultipleRecordsWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        Account account2 = getAccount(2);

        DML.mock('dmlMockId').allInserts();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML().identifier('dmlMockId').insertImmediately(new List<Account>{ account1, account2 });

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        DML.Result result = DML.retrieveResultFor('dmlMockId');

        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be inserted to the database.');
        Assert.areEqual(1, result.inserts().size(), 'Inserted operation result should contain 2 results.');
        Assert.isNotNull(account1.Id, 'Account 1 should have mocked Id.');
        Assert.isNotNull(account2.Id, 'Account 2 should have mocked Id.');

        DML.OperationResult accountResult = result.insertsOf(Account.SObjectType);

        Assert.areEqual(DML.OperationType.INSERT_DML, accountResult.operationType(), 'Inserted operation result should contain insert type.');
        Assert.areEqual(Account.SObjectType, accountResult.objectType(), 'Inserted operation result should contain Account object type.');
        Assert.areEqual(2, accountResult.records().size(), 'Inserted operation result should contain the inserted records.');
        Assert.areEqual(2, accountResult.recordResults().size(), 'Inserted operation result should contain the inserted record results.');
        Assert.isTrue(accountResult.recordResults()[0].isSuccess(), 'Inserted operation result should contain a successful record result.');
        Assert.isNotNull(accountResult.recordResults()[0].id(), 'Inserted operation result should contain a mocked record Id.');
    }


    @IsTest
    static void toUpsertImmediatelySingleRecordWithMocking() {
        // Setup
        Account account1 = getAccount(1);

        DML.mock('dmlMockId').allUpserts();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML().identifier('dmlMockId').upsertImmediately(account1);

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        DML.Result result = DML.retrieveResultFor('dmlMockId');

        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be upserted to the database.');
        Assert.isNotNull(account1.Id, 'Account should have mocked Id.');

        DML.OperationResult accountResult = result.upsertsOf(Account.SObjectType);

        Assert.areEqual(Account.SObjectType, accountResult.objectType(), 'Upserted operation result should contain Account object type.');
        Assert.areEqual(DML.OperationType.UPSERT_DML, accountResult.operationType(), 'Upserted operation result should contain upsert type.');
        Assert.areEqual(1, accountResult.records().size(), 'Upserted operation result should contain the upserted record.');
        Assert.areEqual(1, accountResult.recordResults().size(), 'Upserted operation result should contain the upserted record results.');
        Assert.isTrue(accountResult.recordResults()[0].isSuccess(), 'Upserted operation result should contain a successful record result.');
        Assert.isNotNull(accountResult.recordResults()[0].id(), 'Upserted operation result should contain a mocked record Id.');
    }

    @IsTest
    static void toUpsertImmediatelyMultipleRecordsWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        Account account2 = getAccount(2);

        DML.mock('dmlMockId').allUpserts();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML().identifier('dmlMockId').upsertImmediately(new List<Account>{ account1, account2 });

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        DML.Result result = DML.retrieveResultFor('dmlMockId');

        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be upserted to the database.');
        Assert.areEqual(1, result.upserts().size(), 'Upserted operation result should contain 2 results.');
        Assert.isNotNull(account1.Id, 'Account 1 should have mocked Id.');
        Assert.isNotNull(account2.Id, 'Account 2 should have mocked Id.');

        DML.OperationResult accountResult = result.upsertsOf(Account.SObjectType);

        Assert.areEqual(DML.OperationType.UPSERT_DML, accountResult.operationType(), 'Upserted operation result should contain upsert type.');
        Assert.areEqual(Account.SObjectType, accountResult.objectType(), 'Upserted operation result should contain Account object type.');
        Assert.areEqual(2, accountResult.records().size(), 'Upserted operation result should contain the upserted records.');
        Assert.areEqual(2, accountResult.recordResults().size(), 'Upserted operation result should contain the upserted record results.');
        Assert.isTrue(accountResult.recordResults()[0].isSuccess(), 'Upserted operation result should contain a successful record result.');
        Assert.isNotNull(accountResult.recordResults()[0].id(), 'Upserted operation result should contain a mocked record Id.');
        Assert.isNotNull(accountResult.recordResults()[1].id(), 'Upserted operation result should contain a mocked record Id.');
    }

    // MOCKING - UPDATE IMMEDIATELY

    @IsTest
    static void toUpdateImmediatelySingleRecordWithMocking() {
        // Setup
        Account account1 = getAccount(1);

        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allUpdates();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML().identifier('dmlMockId').updateImmediately(account1);

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        DML.Result result = DML.retrieveResultFor('dmlMockId');

        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be updated to the database.');
        Assert.isNotNull(account1.Id, 'Account should have mocked Id.');

        DML.OperationResult accountResult = result.updatesOf(Account.SObjectType);

        Assert.areEqual(Account.SObjectType, accountResult.objectType(), 'Updated operation result should contain Account object type.');
        Assert.areEqual(DML.OperationType.UPDATE_DML, accountResult.operationType(), 'Updated operation result should contain update type.');
        Assert.areEqual(1, accountResult.records().size(), 'Updated operation result should contain the updated record.');
        Assert.areEqual(1, accountResult.recordResults().size(), 'Updated operation result should contain the updated record results.');
        Assert.isTrue(accountResult.recordResults()[0].isSuccess(), 'Updated operation result should contain a successful record result.');
        Assert.isNotNull(accountResult.recordResults()[0].id(), 'Updated operation result should contain a mocked record Id.');
    }

    @IsTest
    static void toUpdateImmediatelyMultipleRecordsWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        Account account2 = getAccount(2);

        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);
        account2.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allUpdates();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML().identifier('dmlMockId').updateImmediately(new List<Account>{ account1, account2 });

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        DML.Result result = DML.retrieveResultFor('dmlMockId');

        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be updated to the database.');
        Assert.areEqual(1, result.updates().size(), 'Updated operation result should contain 2 results.');
        Assert.isNotNull(account1.Id, 'Account 1 should have mocked Id.');
        Assert.isNotNull(account2.Id, 'Account 2 should have mocked Id.');

        DML.OperationResult accountResult = result.updatesOf(Account.SObjectType);

        Assert.areEqual(DML.OperationType.UPDATE_DML, accountResult.operationType(), 'Updated operation result should contain update type.');
        Assert.areEqual(Account.SObjectType, accountResult.objectType(), 'Updated operation result should contain Account object type.');
        Assert.areEqual(2, accountResult.records().size(), 'Updated operation result should contain the updated records.');
        Assert.areEqual(2, accountResult.recordResults().size(), 'Updated operation result should contain the updated record results.');
        Assert.isTrue(accountResult.recordResults()[0].isSuccess(), 'Updated operation result should contain a successful record result.');
        Assert.isNotNull(accountResult.recordResults()[0].id(), 'Updated operation result should contain a mocked record Id.');
        Assert.isNotNull(accountResult.recordResults()[1].id(), 'Updated operation result should contain a mocked record Id.');
    }


    @IsTest
    static void toDeleteImmediatelySingleRecordWithMocking() {
        // Setup
        Account account1 = getAccount(1);

        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allDeletes();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML().identifier('dmlMockId').deleteImmediately(account1);

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        DML.Result result = DML.retrieveResultFor('dmlMockId');

        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be deleted from the database.');
        Assert.isNotNull(account1.Id, 'Account should have mocked Id.');

        DML.OperationResult accountResult = result.deletesOf(Account.SObjectType);

        Assert.areEqual(Account.SObjectType, accountResult.objectType(), 'Deleted operation result should contain Account object type.');
        Assert.areEqual(DML.OperationType.DELETE_DML, accountResult.operationType(), 'Deleted operation result should contain delete type.');
        Assert.areEqual(1, accountResult.records().size(), 'Deleted operation result should contain the deleted record.');
        Assert.areEqual(1, accountResult.recordResults().size(), 'Deleted operation result should contain the deleted record results.');
        Assert.isTrue(accountResult.recordResults()[0].isSuccess(), 'Deleted operation result should contain a successful record result.');
        Assert.isNotNull(accountResult.recordResults()[0].id(), 'Deleted operation result should contain a mocked record Id.');
    }

    @IsTest
    static void toDeleteImmediatelyByIdsWithMocking() {
        // Setup
        Account account1 = getAccount(1);

        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allDeletes();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML().identifier('dmlMockId').deleteImmediately(account1.Id);

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        DML.Result result = DML.retrieveResultFor('dmlMockId');

        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be deleted from the database.');
        Assert.isNotNull(account1.Id, 'Account should have mocked Id.');

        DML.OperationResult accountResult = result.deletesOf(Account.SObjectType);

        Assert.areEqual(Account.SObjectType, accountResult.objectType(), 'Deleted operation result should contain Account object type.');
        Assert.areEqual(DML.OperationType.DELETE_DML, accountResult.operationType(), 'Deleted operation result should contain delete type.');
        Assert.areEqual(1, accountResult.records().size(), 'Deleted operation result should contain the deleted record.');
        Assert.areEqual(1, accountResult.recordResults().size(), 'Deleted operation result should contain the deleted record results.');
        Assert.isTrue(accountResult.recordResults()[0].isSuccess(), 'Deleted operation result should contain a successful record result.');
        Assert.isNotNull(accountResult.recordResults()[0].id(), 'Deleted operation result should contain a mocked record Id.');
    }

    @IsTest
    static void toDeleteImmediatelyMultipleRecordsWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        Account account2 = getAccount(2);

        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);
        account2.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allDeletes();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML().identifier('dmlMockId').deleteImmediately(new List<Account>{ account1, account2 });

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        DML.Result result = DML.retrieveResultFor('dmlMockId');

        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be deleted from the database.');
        Assert.areEqual(1, result.deletes().size(), 'Deleted operation result should contain 2 results.');
        Assert.isNotNull(account1.Id, 'Account 1 should have mocked Id.');
        Assert.isNotNull(account2.Id, 'Account 2 should have mocked Id.');

        DML.OperationResult accountResult = result.deletesOf(Account.SObjectType);

        Assert.areEqual(Account.SObjectType, accountResult.objectType(), 'Deleted operation result should contain Account object type.');
        Assert.areEqual(DML.OperationType.DELETE_DML, accountResult.operationType(), 'Deleted operation result should contain delete type.');
        Assert.areEqual(Account.SObjectType, accountResult.objectType(), 'Deleted operation result should contain Account object type.');
        Assert.areEqual(2, accountResult.records().size(), 'Deleted operation result should contain the deleted records.');
        Assert.areEqual(2, accountResult.recordResults().size(), 'Deleted operation result should contain the deleted record results.');
        Assert.isTrue(accountResult.recordResults()[0].isSuccess(), 'Deleted operation result should contain a successful record result.');
        Assert.isNotNull(accountResult.recordResults()[0].id(), 'Deleted operation result should contain a mocked record Id.');
        Assert.isNotNull(accountResult.recordResults()[1].id(), 'Deleted operation result should contain a mocked record Id.');
    }

    @IsTest
    static void toDeleteImmediatelyMultipleRecordsByIdsWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        Account account2 = getAccount(2);

        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);
        account2.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allDeletes();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML().identifier('dmlMockId').deleteImmediately(new List<Id>{ account1.Id, account2.Id });

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        DML.Result result = DML.retrieveResultFor('dmlMockId');

        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be deleted from the database.');
        Assert.areEqual(1, result.deletes().size(), 'Deleted operation result should contain 2 results.');
        Assert.isNotNull(account1.Id, 'Account 1 should have mocked Id.');
        Assert.isNotNull(account2.Id, 'Account 2 should have mocked Id.');

        DML.OperationResult accountResult = result.deletesOf(Account.SObjectType);

        Assert.areEqual(Account.SObjectType, accountResult.objectType(), 'Deleted operation result should contain Account object type.');
        Assert.areEqual(DML.OperationType.DELETE_DML, accountResult.operationType(), 'Deleted operation result should contain delete type.');
        Assert.areEqual(2, accountResult.records().size(), 'Deleted operation result should contain the deleted records.');
        Assert.areEqual(2, accountResult.recordResults().size(), 'Deleted operation result should contain the deleted record results.');
        Assert.isTrue(accountResult.recordResults()[0].isSuccess(), 'Deleted operation result should contain a successful record result.');
        Assert.isNotNull(accountResult.recordResults()[0].id(), 'Deleted operation result should contain a mocked record Id.');
        Assert.isNotNull(accountResult.recordResults()[1].id(), 'Deleted operation result should contain a mocked record Id.');
    }


    @IsTest
    static void toUndeleteImmediatelySingleRecordWithMocking() {
        // Setup
        Account account1 = getAccount(1);

        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allUndeletes();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML().identifier('dmlMockId').undeleteImmediately(account1);

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        DML.Result result = DML.retrieveResultFor('dmlMockId');

        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be undeleted from the database.');
        Assert.isNotNull(account1.Id, 'Account should have mocked Id.');

        DML.OperationResult accountResult = result.undeletesOf(Account.SObjectType);

        Assert.areEqual(Account.SObjectType, accountResult.objectType(), 'Undeleted operation result should contain Account object type.');
        Assert.areEqual(DML.OperationType.UNDELETE_DML, accountResult.operationType(), 'Undeleted operation result should contain undelete type.');
        Assert.areEqual(1, accountResult.records().size(), 'Undeleted operation result should contain the undeleted record.');
        Assert.areEqual(1, accountResult.recordResults().size(), 'Undeleted operation result should contain the undeleted record results.');
        Assert.isTrue(accountResult.recordResults()[0].isSuccess(), 'Undeleted operation result should contain a successful record result.');
        Assert.isNotNull(accountResult.recordResults()[0].id(), 'Undeleted operation result should contain a mocked record Id.');
    }

    @IsTest
    static void toUndeleteImmediatelyMultipleRecordsWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        Account account2 = getAccount(2);

        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);
        account2.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allUndeletes();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML().identifier('dmlMockId').undeleteImmediately(new List<Account>{ account1, account2 });

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        DML.Result result = DML.retrieveResultFor('dmlMockId');

        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be undeleted from the database.');
        Assert.areEqual(1, result.undeletes().size(), 'Undeleted operation result should contain 2 results.');
        Assert.isNotNull(account1.Id, 'Account 1 should have mocked Id.');
        Assert.isNotNull(account2.Id, 'Account 2 should have mocked Id.');

        DML.OperationResult accountResult = result.undeletesOf(Account.SObjectType);

        Assert.areEqual(DML.OperationType.UNDELETE_DML, accountResult.operationType(), 'Undeleted operation result should contain undelete type.');
        Assert.areEqual(Account.SObjectType, accountResult.objectType(), 'Undeleted operation result should contain Account object type.');
        Assert.areEqual(2, accountResult.records().size(), 'Undeleted operation result should contain the undeleted records.');
        Assert.areEqual(2, accountResult.recordResults().size(), 'Undeleted operation result should contain the undeleted record results.');
        Assert.isTrue(accountResult.recordResults()[0].isSuccess(), 'Undeleted operation result should contain a successful record result.');
        Assert.isNotNull(accountResult.recordResults()[0].id(), 'Undeleted operation result should contain a mocked record Id.');
        Assert.isNotNull(accountResult.recordResults()[1].id(), 'Undeleted operation result should contain a mocked record Id.');
    }

    @IsTest
    static void undeleteImmediatelyByIdWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allUndeletes();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML().identifier('dmlMockId').undeleteImmediately(account1.Id);

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        DML.Result result = DML.retrieveResultFor('dmlMockId');

        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be undeleted from the database.');
        Assert.isNotNull(account1.Id, 'Account should have mocked Id.');

        DML.OperationResult accountResult = result.undeletesOf(Account.SObjectType);

        Assert.areEqual(Account.SObjectType, accountResult.objectType(), 'Undeleted operation result should contain Account object type.');
        Assert.areEqual(DML.OperationType.UNDELETE_DML, accountResult.operationType(), 'Undeleted operation result should contain undelete type.');
        Assert.areEqual(1, accountResult.records().size(), 'Undeleted operation result should contain the undeleted record.');
        Assert.areEqual(1, accountResult.recordResults().size(), 'Undeleted operation result should contain the undeleted record results.');
        Assert.isTrue(accountResult.recordResults()[0].isSuccess(), 'Undeleted operation result should contain a successful record result.');
        Assert.isNotNull(accountResult.recordResults()[0].id(), 'Undeleted operation result should contain a mocked record Id.');
    }

    @IsTest
    static void undeleteImmediatelyByIdsWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        Account account2 = getAccount(2);

        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);
        account2.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allUndeletes();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML().identifier('dmlMockId').undeleteImmediately(new List<Id>{ account1.Id, account2.Id });

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        DML.Result result = DML.retrieveResultFor('dmlMockId');

        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be undeleted from the database.');
        Assert.isNotNull(account1.Id, 'Account 1 should have mocked Id.');
        Assert.isNotNull(account2.Id, 'Account 2 should have mocked Id.');

        DML.OperationResult accountResult = result.undeletesOf(Account.SObjectType);

        Assert.areEqual(Account.SObjectType, accountResult.objectType(), 'Undeleted operation result should contain Account object type.');
        Assert.areEqual(DML.OperationType.UNDELETE_DML, accountResult.operationType(), 'Undeleted operation result should contain undelete type.');
        Assert.areEqual(2, accountResult.records().size(), 'Undeleted operation result should contain the undeleted records.');
        Assert.areEqual(2, accountResult.recordResults().size(), 'Undeleted operation result should contain the undeleted record results.');
        Assert.isTrue(accountResult.recordResults()[0].isSuccess(), 'Undeleted operation result should contain a successful record result.');
        Assert.isTrue(accountResult.recordResults()[1].isSuccess(), 'Undeleted operation result should contain a successful record result.');
        Assert.isNotNull(accountResult.recordResults()[0].id(), 'Undeleted operation result should contain a mocked record Id.');
        Assert.isNotNull(accountResult.recordResults()[1].id(), 'Undeleted operation result should contain a mocked record Id.');
    }


    @IsTest
    static void publishImmediatelySingleRecordWithMocking() {
        // Setup
        FlowOrchestrationEvent event = new FlowOrchestrationEvent();

        DML.mock('dmlMockId').allPublishes();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML().identifier('dmlMockId').publishImmediately(event);

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        // Verify
        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(1, result.events().size(), 'Published operation result should contain 1 result.');
        Assert.areEqual(
            FlowOrchestrationEvent.SObjectType,
            result.eventsOf(FlowOrchestrationEvent.SObjectType).objectType(),
            'Published operation result should contain FlowOrchestrationEvent object type.'
        );
        Assert.areEqual(
            DML.OperationType.PUBLISH_DML,
            result.eventsOf(FlowOrchestrationEvent.SObjectType).operationType(),
            'Published operation result should contain publish type.'
        );
        Assert.areEqual(1, result.eventsOf(FlowOrchestrationEvent.SObjectType).records().size(), 'Published operation result should contain the published record.');
        Assert.areEqual(1, result.eventsOf(FlowOrchestrationEvent.SObjectType).recordResults().size(), 'Published operation result should contain the published record results.');
        Assert.isTrue(result.eventsOf(FlowOrchestrationEvent.SObjectType).recordResults()[0].isSuccess(), 'Published operation result should contain a successful record result.');
        Assert.isNotNull(result.eventsOf(FlowOrchestrationEvent.SObjectType).recordResults()[0].id(), 'Published operation result should contain a mocked record Id.');
    }

    @IsTest
    static void publishImmediatelyMultipleRecordsWithMocking() {
        // Setup
        FlowOrchestrationEvent event1 = new FlowOrchestrationEvent();
        FlowOrchestrationEvent event2 = new FlowOrchestrationEvent();

        DML.mock('dmlMockId').allPublishes();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML().identifier('dmlMockId').publishImmediately(new List<FlowOrchestrationEvent>{ event1, event2 });

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        // Verify
        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(1, result.events().size(), 'Published operation result should contain 1 result.');
        Assert.areEqual(
            FlowOrchestrationEvent.SObjectType,
            result.eventsOf(FlowOrchestrationEvent.SObjectType).objectType(),
            'Published operation result should contain FlowOrchestrationEvent object type.'
        );
        Assert.areEqual(
            DML.OperationType.PUBLISH_DML,
            result.eventsOf(FlowOrchestrationEvent.SObjectType).operationType(),
            'Published operation result should contain publish type.'
        );
        Assert.areEqual(2, result.eventsOf(FlowOrchestrationEvent.SObjectType).records().size(), 'Published operation result should contain the published records.');
        Assert.areEqual(2, result.eventsOf(FlowOrchestrationEvent.SObjectType).recordResults().size(), 'Published operation result should contain the published record results.');
        Assert.isTrue(result.eventsOf(FlowOrchestrationEvent.SObjectType).recordResults()[0].isSuccess(), 'Published operation result should contain a successful record result.');
        Assert.isTrue(result.eventsOf(FlowOrchestrationEvent.SObjectType).recordResults()[1].isSuccess(), 'Published operation result should contain a successful record result.');
        Assert.isNotNull(result.eventsOf(FlowOrchestrationEvent.SObjectType).recordResults()[0].id(), 'Published operation result should contain a mocked record Id.');
        Assert.isNotNull(result.eventsOf(FlowOrchestrationEvent.SObjectType).recordResults()[1].id(), 'Published operation result should contain a mocked record Id.');
    }


    @IsTest
    static void retrieveResultForWhichDoesNotExist() {
        // Setup
        DML.mock('dmlMockId').allInserts();

        // Test
        Test.startTest();
        DML.Result result = DML.retrieveResultFor('dmlMockId');
        Test.stopTest();

        // Verify
        Assert.isNotNull(result, 'Empty result should be returned when no commitWork has run for the identifier.');
        Assert.areEqual(0, result.all().size(), 'Result should contain 0 operation results.');
        Assert.areEqual(0, result.inserts().size(), 'Inserted operation result should contain 0 results.');
        Assert.areEqual(0, result.upserts().size(), 'Upserted operation result should contain 0 results.');
        Assert.areEqual(0, result.updates().size(), 'Updated operation result should contain 0 results.');
        Assert.areEqual(0, result.deletes().size(), 'Deleted operation result should contain 0 results.');
        Assert.areEqual(0, result.undeletes().size(), 'Undeleted operation result should contain 0 results.');
        Assert.areEqual(0, result.merges().size(), 'Merged operation result should contain 0 results.');
        Assert.areEqual(0, result.events().size(), 'Published operation result should contain 0 results.');
    }

    @IsTest
    static void retrieveResultForWhenCommittedTwiceWithSameIdentifier() {
        // Setup
        Account account1 = getAccount(1);
        Account account2 = getAccount(2);

        DML.mock('dmlMockId').allInserts();

        new DML().toInsert(account1).identifier('dmlMockId').commitWork();

        Assert.areEqual(1, DML.retrieveResultFor('dmlMockId').insertsOf(Account.SObjectType).successes().size(), 'Result should contain the first successful record.');

        // Test
        Test.startTest();
        new DML().toInsert(account2).identifier('dmlMockId').commitWork();
        Test.stopTest();

        // Verify
        DML.OperationResult result = DML.retrieveResultFor('dmlMockId').insertsOf(Account.SObjectType);

        Assert.areEqual(2, result.records().size(), 'Result should contain records from both commits.');
        Assert.areEqual(2, result.successes().size(), 'Result should contain successful records from both commits.');
        Assert.isFalse(result.hasFailures(), 'Result should not have failures.');
    }

    @IsTest
    static void retrieveResultForWhenSecondCommitWithSameIdentifierFails() {
        // Setup
        Account account1 = getAccount(1);
        Account account2 = getAccount(2);

        DML.mock('dmlMockId').allInserts();

        new DML().toInsert(account1).identifier('dmlMockId').commitWork();

        Assert.isFalse(DML.retrieveResultFor('dmlMockId').insertsOf(Account.SObjectType).hasFailures(), 'Result should not have failures after the first commit.');

        DML.mock('dmlMockId').exceptionOnInserts();

        // Test
        Test.startTest();
        new DML().toInsert(account2).allowPartialSuccess().identifier('dmlMockId').commitWork();
        Test.stopTest();

        // Verify
        DML.OperationResult result = DML.retrieveResultFor('dmlMockId').insertsOf(Account.SObjectType);

        Assert.areEqual(2, result.records().size(), 'Result should contain records from both commits.');
        Assert.areEqual(1, result.successes().size(), 'Result should contain the successful record from the first commit.');
        Assert.areEqual(1, result.failures().size(), 'Result should contain the failed record from the second commit.');
        Assert.areEqual(1, result.errors().size(), 'Result should contain the error from the second commit.');
        Assert.isTrue(result.hasFailures(), 'Result should have failures after the second commit.');
    }


    @IsTest
    static void sharedDmlInstanceWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        Account account2 = getAccount(2);

        DML.mock('dmlMockId').allInserts();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        DML.Shared.identifier('dmlMockId').toInsert(account1).toInsert(account2).commitWork();

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        DML.Result result = DML.retrieveResultFor('dmlMockId');

        // Verify
        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be inserted to the database.');
        Assert.areEqual(1, result.inserts().size(), 'Inserted operation result should contain 1 result.');
        Assert.areEqual(2, result.insertsOf(Account.SObjectType).records().size(), 'Inserted operation result should contain 2 records.');
        Assert.isTrue(result.insertsOf(Account.SObjectType).recordResults()[0].isSuccess(), 'Inserted operation result should contain a successful record result.');
        Assert.isTrue(result.insertsOf(Account.SObjectType).recordResults()[1].isSuccess(), 'Inserted operation result should contain a successful record result.');
    }

    @IsTest
    static void sharedDmlInstanceDiscardWork() {
        // Setup
        Account account1 = getAccount(1);
        Account account2 = getAccount(2);

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        DML.Shared.toInsert(account1).toInsert(account2).discardWork();
        DML.Shared.commitWork();

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be executed, because work was discarded.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No accounts should be inserted, because work was discarded.');
        Assert.isNull(account1.Id, 'Account 1 should not have an Id.');
        Assert.isNull(account2.Id, 'Account 2 should not have an Id.');
    }

    @IsTest
    static void toInsertWithInvalidRelationshipSingleRecord() {
        // Setup
        Account newAccount = getAccount(1);
        Contact newContact = getContact(1);

        // Test
        Test.startTest();
        Exception expectedException = null;

        try {
            new DML().toInsert(newAccount).toInsert(DML.Record(newContact).withRelationship(Contact.LastName, newAccount)).commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
        Assert.areEqual('Invalid argument: LastName. Field supplied is not a relationship field.', expectedException.getMessage(), 'Expected exception message should be thrown.');
    }

    @IsTest
    static void toInsertWithInvalidTargetRelationshipFieldSingleRecord() {
        // Setup
        Account newAccount = getAccount(1);
        Contact newContact = getContact(1);

        // Test
        Test.startTest();
        Exception expectedException = null;

        try {
            new DML().toInsert(newAccount).toInsert(DML.Record(newContact).withRelationship(Contact.LastName, Account.Name, 'Test')).commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
        Assert.areEqual(
            'Invalid argument: relationshipField. Field supplied is not a relationship field.',
            expectedException.getMessage(),
            'Expected exception message should be thrown.'
        );
    }

    @IsTest
    static void recordWithEmptyId() {
        // Setup
        Account account = getAccount(1);

        // Test
        Test.startTest();
        Exception expectedException = null;
        try {
            new DML().toInsert(DML.Record(account.Id)).commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
        Assert.isTrue(expectedException.getMessage().contains('Invalid argument: recordId. Record ID cannot be null.'), 'Expected exception message should be thrown.');
    }

    @IsTest
    static void toInsertWithInvalidExternalRelationshipSingleRecord() {
        // Setup
        Account newAccount = getAccount(1);
        Contact newContact = getContact(1);

        // Test
        Test.startTest();
        Exception expectedException = null;

        try {
            new DML().toInsert(newAccount).toInsert(DML.Record(newContact).withRelationship(Contact.AccountId, Account.Name, 'Test')).commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
        Assert.areEqual(
            'Invalid argument: externalIdField. Field supplied is not marked as an External Identifier.',
            expectedException.getMessage(),
            'Expected exception message should be thrown.'
        );
    }

    @IsTest
    static void toInsertWithInvalidTargetRelationshipFieldMultipleRecords() {
        // Setup
        Account newAccount = getAccount(1);
        Contact newContact1 = getContact(1);
        Contact newContact2 = getContact(2);

        List<Contact> contacts = new List<Contact>{ newContact1, newContact2 };

        // Test
        Test.startTest();
        Exception expectedException = null;

        try {
            new DML().toInsert(newAccount).toInsert(DML.Records(contacts).withRelationship(Contact.LastName, newAccount)).commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
        Assert.areEqual('Invalid argument: LastName. Field supplied is not a relationship field.', expectedException.getMessage(), 'Expected exception message should be thrown.');
    }

    @IsTest
    static void toInsertWithInvalidExternalRelationshipMultipleRecords() {
        // Setup
        Account newAccount = getAccount(1);
        Contact newContact1 = getContact(1);
        Contact newContact2 = getContact(2);

        List<Contact> contacts = new List<Contact>{ newContact1, newContact2 };

        // Test
        Test.startTest();
        Exception expectedException = null;

        try {
            new DML().toInsert(newAccount).toInsert(DML.Records(contacts).withRelationship(Contact.LastName, Account.Name, 'Test')).commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
        Assert.areEqual(
            'Invalid argument: relationshipField. Field supplied is not a relationship field.',
            expectedException.getMessage(),
            'Expected exception message should be thrown.'
        );
    }

    @IsTest
    static void toInsertWithInvalidExternalIdFieldMultipleRecords() {
        // Setup
        Account newAccount = getAccount(1);
        Contact newContact1 = getContact(1);
        Contact newContact2 = getContact(2);

        List<Contact> contacts = new List<Contact>{ newContact1, newContact2 };

        // Test
        Test.startTest();
        Exception expectedException = null;

        try {
            new DML().toInsert(newAccount).toInsert(DML.Records(contacts).withRelationship(Contact.AccountId, Account.Name, 'Test')).commitWork();
        } catch (Exception e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
        Assert.areEqual(
            'Invalid argument: externalIdField. Field supplied is not marked as an External Identifier.',
            expectedException.getMessage(),
            'Expected exception message should be thrown.'
        );
    }


    @IsTest
    static void toUpdateWithoutExistingIds() {
        // Setup
        Account account = getAccount(1);

        DmlException expectedException = null;

        // Test
        Test.startTest();
        try {
            new DML().toUpdate(account).commitWork();
        } catch (DmlException e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
        Assert.areEqual('Only existing records can be updated.', expectedException.getMessage(), 'Expected exception message should be thrown.');
    }


    @IsTest
    static void toUndeleteWithoutExistingIds() {
        // Setup
        Account account = getAccount(1);

        DmlException expectedException = null;

        // Test
        Test.startTest();
        try {
            new DML().toUndelete(account).commitWork();
        } catch (DmlException e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
        Assert.areEqual('Only deleted records can be undeleted.', expectedException.getMessage(), 'Expected exception message should be thrown.');
    }


    @IsTest
    static void insertUpdateDeleteWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        Contact contact1 = getContact(1);

        DML.mock('dmlMockId').allInserts().allUpdates().allDeletes();

        // Test
        Test.startTest();
        Integer dmlsBefore = Limits.getDMLStatements();

        new DML()
            .identifier('dmlMockId')
            .toInsert(account1)
            .toInsert(DML.Record(contact1).withRelationship(Contact.AccountId, account1))
            .toUpdate(DML.Record(account1).with(Account.Description, 'Updated'))
            .toDelete(contact1)
            .commitWork();

        Integer dmlsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        DML.Result result = DML.retrieveResultFor('dmlMockId');

        Assert.areEqual(0, dmlsAfter - dmlsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should exist in the database.');
        Assert.areEqual(0, [SELECT COUNT() FROM Contact], 'No records should exist in the database.');
        Assert.areEqual(2, result.inserts().size(), 'Inserted operation result should contain 2 object types.');
        Assert.areEqual(1, result.updates().size(), 'Updated operation result should contain 1 object type.');
        Assert.areEqual(1, result.deletes().size(), 'Deleted operation result should contain 1 object type.');
    }


    @IsTest
    static void customOperationOrder() {
        // Setup
        Account account1 = getAccount(1);
        Contact contact1 = getContact(1);
        contact1.Id = DML.randomIdGenerator.get(Contact.SObjectType);

        DML.mock('dmlMockId').exceptionOnInserts().exceptionOnDeletes();

        DmlException expectedException = null;

        // Test
        Test.startTest();
        Integer dmlStatementsBefore = Limits.getDMLStatements();

        try {
            new DML(new List<DML.OperationType>{ DML.OperationType.DELETE_DML, DML.OperationType.INSERT_DML })
                .toInsert(account1)
                .toDelete(contact1)
                .identifier('dmlMockId')
                .commitWork();
        } catch (DmlException e) {
            expectedException = e;
        }

        Integer dmlStatementsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        Assert.areEqual(0, dmlStatementsAfter - dmlStatementsBefore, 'No DML statements should be executed.');
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
        Assert.areEqual('Exception thrown for DELETE_DML operation.', expectedException.getMessage(), 'Delete should be executed before insert, so the delete exception should be thrown first.');
    }

    @IsTest
    static void customOperationOrderWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        Contact contact1 = getContact(1);
        contact1.Id = DML.randomIdGenerator.get(Contact.SObjectType);

        DML.mock('dmlMockId').allDmls();

        // Test
        Test.startTest();
        Integer dmlStatementsBefore = Limits.getDMLStatements();

        DML.Result result = new DML(new List<DML.OperationType>{ DML.OperationType.DELETE_DML, DML.OperationType.INSERT_DML })
            .toInsert(account1)
            .toDelete(contact1)
            .identifier('dmlMockId')
            .commitWork();

        Integer dmlStatementsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        Assert.areEqual(0, dmlStatementsAfter - dmlStatementsBefore, 'No DML statements should be executed.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should exist in the database.');
        Assert.areEqual(1, result.inserts().size(), 'Inserted operation result should contain 1 object type.');
        Assert.areEqual(1, result.deletes().size(), 'Deleted operation result should contain 1 object type.');
        Assert.isNotNull(account1.Id, 'Account should have mocked Id.');
    }

    @IsTest
    static void customOperationOrderWithNotListedOperation() {
        // Setup
        Account account1 = getAccount(1);

        DmlException expectedException = null;

        // Test
        Test.startTest();
        try {
            new DML(new List<DML.OperationType>{ DML.OperationType.DELETE_DML }).toInsert(account1);
        } catch (DmlException e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
        Assert.areEqual('INSERT_DML operation is not listed in the custom operation order.', expectedException.getMessage(), 'Expected exception message should be thrown.');
    }

    @IsTest
    static void customOperationOrderDiscardWork() {
        // Setup
        Account account1 = getAccount(1);

        // Test
        Test.startTest();
        Integer dmlStatementsBefore = Limits.getDMLStatements();

        DML.Result result = new DML(new List<DML.OperationType>{ DML.OperationType.INSERT_DML })
            .toInsert(account1)
            .discardWork()
            .commitWork();

        Integer dmlStatementsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        Assert.areEqual(0, dmlStatementsAfter - dmlStatementsBefore, 'No DML statements should be executed.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be inserted in the database.');
        Assert.areEqual(0, result.inserts().size(), 'Inserted operation result should contain 0 results.');
        Assert.isNull(account1.Id, 'Account should not have an Id.');
    }


    @IsTest
    static void loggerNotCalledWithMocking() {
        // Setup
        TestLogger testLogger = new TestLogger();
        DML.dmlLogger = testLogger;

        Account account1 = getAccount(1);

        DML.mock('dmlMockId').allDmls().exceptionOnInserts();

        DmlException expectedException = null;

        // Test
        Test.startTest();
        Integer dmlStatementsBefore = Limits.getDMLStatements();

        try {
            new DML().toInsert(account1).identifier('dmlMockId').commitWork();
        } catch (DmlException e) {
            expectedException = e;
        }

        Integer dmlStatementsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        Assert.areEqual(0, dmlStatementsAfter - dmlStatementsBefore, 'No DML statements should be executed.');
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
        Assert.isNull(testLogger.capturedResult, 'Logger should not be called for mocked operations.');
    }

    @IsTest
    static void operationIdIsExposedOnResult() {
        // Setup
        Account account1 = getAccount(1);
        Contact contact1 = getContact(1);

        DML.mock('dmlMockId').allInserts();

        // Test
        Test.startTest();
        DML.Result result = new DML().toInsert(account1).toInsert(contact1).identifier('dmlMockId').commitWork();
        Test.stopTest();

        // Verify
        String accountOperationId = result.insertsOf(Account.SObjectType).operationId();
        String contactOperationId = result.insertsOf(Contact.SObjectType).operationId();

        Assert.isNotNull(accountOperationId, 'Account insert should have an operation id.');
        Assert.isNotNull(contactOperationId, 'Contact insert should have an operation id.');
        Assert.areNotEqual(accountOperationId, contactOperationId, 'Each operation should have its own operation id.');
        Assert.areEqual(UUID.fromString(accountOperationId).toString(), accountOperationId, 'Operation id should be a UUID.');
        Assert.isFalse(accountOperationId.contains('Account'), 'Operation id should not expose operation details.');
    }

    @IsTest
    static void toInsertSameRecordTwice() {
        // Setup
        Account account1 = getAccount(1);

        DmlException expectedException = null;

        // Test
        Test.startTest();
        try {
            new DML().toInsert(account1).toInsert(account1).commitWork();
        } catch (DmlException e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
        Assert.areEqual('Duplicate records found during registration. Fix the code.', expectedException.getMessage(), 'Expected exception message should be thrown.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be inserted in the database.');
    }

    @IsTest
    static void toUpsertSameRecordTwice() {
        // Setup
        Id accountId = DML.randomIdGenerator.get(Account.SObjectType);

        DmlException expectedException = null;

        // Test
        Test.startTest();
        try {
            new DML().toUpsert(new Account(Id = accountId, Name = 'Test Account 1')).toUpsert(new Account(Id = accountId, Website = 'mywebsite.com')).commitWork();
        } catch (DmlException e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
        Assert.areEqual(
            'Duplicate records found during registration. Fix the code or use the combineOnDuplicate() method.',
            expectedException.getMessage(),
            'Expected exception message should be thrown.'
        );
    }

    @IsTest
    static void toUpsertSameRecordTwiceWithCombineOnDuplicate() {
        // Setup
        Id accountId = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allUpserts();

        // Test
        Test.startTest();
        DML.Result result = new DML()
            .combineOnDuplicate()
            .toUpsert(new Account(Id = accountId, Name = 'Test Account 1', Website = 'mywebsite.com'))
            .toUpsert(new Account(Id = accountId, Name = 'Test Account 2'))
            .identifier('dmlMockId')
            .commitWork();
        Test.stopTest();

        // Verify
        DML.OperationResult operationResult = result.upsertsOf(Account.SObjectType);
        Account combinedAccount = (Account) operationResult.records()[0];

        Assert.areEqual(1, operationResult.records().size(), 'Records should be combined into one.');
        Assert.areEqual(accountId, combinedAccount.Id, 'Combined record should keep the Id.');
        Assert.areEqual('Test Account 2', combinedAccount.Name, 'Later registration should override the field value.');
        Assert.areEqual('mywebsite.com', combinedAccount.Website, 'Field set only in the earlier registration should be kept.');
    }

    @IsTest
    static void toUpsertSameRecordTwiceWithCombineOnDuplicateKeepsRelationship() {
        // Setup
        Id contactId = DML.randomIdGenerator.get(Contact.SObjectType);
        Account account1 = getAccount(1);

        DML.mock('dmlMockId').allDmls();

        // Test
        Test.startTest();
        DML.Result result = new DML()
            .combineOnDuplicate()
            .toUpsert(new Contact(Id = contactId, LastName = 'Doe'))
            .toUpsert(DML.Record(new Contact(Id = contactId, FirstName = 'John')).withRelationship(Contact.AccountId, account1))
            .toInsert(account1)
            .identifier('dmlMockId')
            .commitWork();
        Test.stopTest();

        // Verify
        DML.OperationResult operationResult = result.upsertsOf(Contact.SObjectType);
        Contact combinedContact = (Contact) operationResult.records()[0];

        Assert.areEqual(1, operationResult.records().size(), 'Records should be combined into one.');
        Assert.areEqual('Doe', combinedContact.LastName, 'Field set only in the earlier registration should be kept.');
        Assert.areEqual('John', combinedContact.FirstName, 'Field from the later registration should be added.');
        Assert.isNotNull(account1.Id, 'Account should be inserted.');
        Assert.areEqual(account1.Id, combinedContact.AccountId, 'Combined record should keep the relationship to the account registered after it.');
    }

    @IsTest
    static void combineOnDuplicateKeepsRelationship() {
        // Setup
        Id accountId = DML.randomIdGenerator.get(Account.SObjectType);
        Account parentAccount = new Account(Id = DML.randomIdGenerator.get(Account.SObjectType));

        DML.mock('dmlMockId').allUpdates();

        // Test
        Test.startTest();
        new DML()
            .combineOnDuplicate()
            .toUpdate(new Account(Id = accountId, Description = 'Combined'))
            .toUpdate(DML.Record(new Account(Id = accountId)).withRelationship(Account.ParentId, parentAccount))
            .identifier('dmlMockId')
            .commitWork();
        Test.stopTest();

        // Verify
        DML.Result result = DML.retrieveResultFor('dmlMockId');
        Account combinedAccount = (Account) result.updatesOf(Account.SObjectType).records()[0];

        Assert.areEqual(1, result.updatesOf(Account.SObjectType).records().size(), 'Records should be combined into one.');
        Assert.areEqual('Combined', combinedAccount.Description, 'Combined record should keep the field value.');
        Assert.areEqual(parentAccount.Id, combinedAccount.ParentId, 'Combined record should keep the relationship.');
    }

    @IsTest
    static void toInsertChildBeforeParent() {
        // Setup
        Account account1 = getAccount(1);
        Contact contact1 = getContact(1);

        DML.mock('dmlMockId').allInserts();

        // Test
        Test.startTest();
        new DML()
            .toInsert(DML.Record(contact1).withRelationship(Contact.AccountId, account1))
            .toInsert(account1)
            .identifier('dmlMockId')
            .commitWork();
        Test.stopTest();

        // Verify
        Assert.isNotNull(account1.Id, 'Account should be inserted.');
        Assert.areEqual(account1.Id, contact1.AccountId, 'Contact should be related to the account registered after it.');
    }

    @IsTest
    static void toInsertHierarchyRegisteredBottomUp() {
        // Setup
        Account grandParentAccount = getAccount(1);
        Account parentAccount = getAccount(2);
        Contact contact1 = getContact(1);

        DML.mock('dmlMockId').allInserts();

        // Test
        Test.startTest();
        new DML()
            .toInsert(DML.Record(contact1).withRelationship(Contact.AccountId, parentAccount))
            .toInsert(DML.Record(parentAccount).withRelationship(Account.ParentId, grandParentAccount))
            .toInsert(grandParentAccount)
            .identifier('dmlMockId')
            .commitWork();
        Test.stopTest();

        // Verify
        Assert.areEqual(parentAccount.Id, contact1.AccountId, 'Contact should be related to the parent account.');
        Assert.areEqual(grandParentAccount.Id, parentAccount.ParentId, 'Parent account should be related to the grandparent account.');
    }

    @IsTest
    static void toInsertWithUnregisteredParent() {
        // Setup
        Account unregisteredAccount = getAccount(1);
        Contact contact1 = getContact(1);

        DmlException expectedException = null;

        // Test
        Test.startTest();
        try {
            new DML().toInsert(DML.Record(contact1).withRelationship(Contact.AccountId, unregisteredAccount)).commitWork();
        } catch (DmlException e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
        Assert.areEqual(
            'Related record has no Id and is not registered in the unit of work.',
            expectedException.getMessage(),
            'Expected exception message should be thrown.'
        );
    }

    @IsTest
    static void commitWorkKeepsResultsStoredByImmediateOperations() {
        // Setup
        Account account1 = getAccount(1);
        Account account2 = getAccount(2);

        DML.mock('dmlMockId').allInserts();

        // Test
        Test.startTest();
        DML.Committable db = new DML().identifier('dmlMockId');

        db.insertImmediately(account1);
        db.toInsert(account2).commitWork();
        Test.stopTest();

        // Verify
        DML.Result result = DML.retrieveResultFor('dmlMockId');

        Assert.areEqual(2, result.insertsOf(Account.SObjectType).records().size(), 'Stored result should contain records from both operations.');
    }

    @IsTest
    static void combineOnDuplicateRegisteredAfterFirstRecord() {
        // Setup
        Id accountId = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allUpdates();

        // Test
        Test.startTest();
        new DML()
            .toUpdate(new Account(Id = accountId, Website = 'mywebsite.com'))
            .combineOnDuplicate()
            .toUpdate(new Account(Id = accountId, Description = 'Combined'))
            .identifier('dmlMockId')
            .commitWork();
        Test.stopTest();

        // Verify
        DML.Result result = DML.retrieveResultFor('dmlMockId');
        Account combinedAccount = (Account) result.updatesOf(Account.SObjectType).records()[0];

        Assert.areEqual(1, result.updatesOf(Account.SObjectType).records().size(), 'Records should be combined into one.');
        Assert.areEqual('mywebsite.com', combinedAccount.Website, 'Combined record should keep the first registration value.');
        Assert.areEqual('Combined', combinedAccount.Description, 'Combined record should keep the second registration value.');
    }

    @IsTest
    static void toInsertWithChunkSize() {
        // Setup
        List<Account> accounts = new List<Account>{ getAccount(1), getAccount(2), getAccount(3), getAccount(4), getAccount(5) };

        // Test
        Test.startTest();
        Integer dmlStatementsBefore = Limits.getDMLStatements();

        DML.Result result = new DML().toInsert(accounts).chunkSize(2).commitWork();

        Integer dmlStatementsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        Assert.areEqual(3, dmlStatementsAfter - dmlStatementsBefore, '3 DML statements should be executed (5 records in chunks of 2).');
        Assert.areEqual(5, [SELECT COUNT() FROM Account], 'All accounts should be inserted in the database.');
        Assert.areEqual(1, result.inserts().size(), 'Inserted operation result should contain 1 object type.');
        Assert.areEqual(5, result.insertsOf(Account.SObjectType).records().size(), 'Inserted operation result should contain records from all chunks.');
        Assert.areEqual(5, result.insertsOf(Account.SObjectType).successes().size(), 'All records should be successful.');
    }

    @IsTest
    static void toInsertWithChunkSizeWithMocking() {
        // Setup
        List<Account> accounts = new List<Account>{ getAccount(1), getAccount(2), getAccount(3) };

        DML.mock('dmlMockId').allInserts();

        // Test
        Test.startTest();
        Integer dmlStatementsBefore = Limits.getDMLStatements();

        DML.Result result = new DML().toInsert(accounts).chunkSize(2).identifier('dmlMockId').commitWork();

        Integer dmlStatementsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        Assert.areEqual(0, dmlStatementsAfter - dmlStatementsBefore, 'No DML statements should be made, because of the mocking.');
        Assert.areEqual(0, [SELECT COUNT() FROM Account], 'No records should be inserted to the database.');
        Assert.areEqual(3, result.insertsOf(Account.SObjectType).records().size(), 'Inserted operation result should contain records from all chunks.');
        Assert.isNotNull(accounts[2].Id, 'Record from the last chunk should have mocked Id.');
    }

    @IsTest
    static void insertImmediatelyWithChunkSize() {
        // Setup
        List<Account> accounts = new List<Account>{ getAccount(1), getAccount(2), getAccount(3) };

        // Test
        Test.startTest();
        Integer dmlStatementsBefore = Limits.getDMLStatements();

        DML.OperationResult result = new DML().chunkSize(2).insertImmediately(accounts);

        Integer dmlStatementsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        Assert.areEqual(2, dmlStatementsAfter - dmlStatementsBefore, '2 DML statements should be executed (3 records in chunks of 2).');
        Assert.areEqual(3, [SELECT COUNT() FROM Account], 'All accounts should be inserted in the database.');
        Assert.areEqual(DML.OperationType.INSERT_DML, result.operationType(), 'Operation result should contain insert type.');
        Assert.areEqual(Account.SObjectType, result.objectType(), 'Operation result should contain Account object type.');
        Assert.areEqual(3, result.records().size(), 'Operation result should contain records from all chunks.');
    }

    @IsTest
    static void dmlStatementsMatchLimits() {
        // Setup
        List<Account> accounts = new List<Account>{ getAccount(1), getAccount(2), getAccount(3), getAccount(4), getAccount(5) };

        // Test
        Test.startTest();
        Integer dmlStatementsBefore = Limits.getDMLStatements();

        DML.Result result = new DML().toInsert(accounts).chunkSize(2).commitWork();

        Integer dmlStatementsAfter = Limits.getDMLStatements();
        Test.stopTest();

        // Verify
        Assert.areEqual(dmlStatementsAfter - dmlStatementsBefore, result.dmlStatements(), 'Result should count the DML statements that were executed.');
        Assert.areEqual(3, result.insertsOf(Account.SObjectType).dmlStatements(), 'Operation result should count 3 statements (5 records in chunks of 2).');
        Assert.areEqual(5, result.dmlRows(), 'Result should count all processed records.');
    }

    @IsTest
    static void dmlStatementsWithChunkSizeWithMocking() {
        // Setup
        List<Account> accounts = new List<Account>();

        for (Integer i = 0; i < 450; i++) {
            accounts.add(getAccount(i));
        }

        DML.mock('dmlMockId').allInserts();

        // Test
        Test.startTest();
        DML.Result result = new DML().chunkSize(200).toInsert(accounts).identifier('dmlMockId').commitWork();
        Test.stopTest();

        // Verify
        Assert.areEqual(3, result.insertsOf(Account.SObjectType).dmlStatements(), 'Mocked chunks should be counted (200 + 200 + 50).');
        Assert.areEqual(3, result.dmlStatements(), 'Result should count the statements of every operation.');
        Assert.areEqual(450, result.dmlRows(), 'Result should count all processed records.');
    }

    @IsTest
    static void dmlStatementsForHardDelete() {
        // Setup
        Account account1 = getAccount(1);
        account1.Id = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allDeletes();

        // Test
        Test.startTest();
        DML.Result result = new DML().toHardDelete(account1).identifier('dmlMockId').commitWork();
        Test.stopTest();

        // Verify
        Assert.areEqual(2, result.deletesOf(Account.SObjectType).dmlStatements(), 'Hard delete should count the delete and the empty recycle bin statements.');
        Assert.areEqual(1, result.dmlRows(), 'Result should count the deleted record once.');
    }

    @IsTest
    static void dmlStatementsAcrossOperationsAndDependencies() {
        // Setup
        Account account1 = getAccount(1);
        Contact contact1 = getContact(1);
        Account existingAccount = new Account(Id = DML.randomIdGenerator.get(Account.SObjectType), Name = 'Existing Account');

        DML.mock('dmlMockId').allDmls();

        // Test
        Test.startTest();
        DML.Result result = new DML()
            .toInsert(account1)
            .toInsert(DML.Record(contact1).withRelationship(Contact.AccountId, account1))
            .toUpdate(existingAccount)
            .identifier('dmlMockId')
            .commitWork();
        Test.stopTest();

        // Verify
        Assert.areEqual(1, result.insertsOf(Account.SObjectType).dmlStatements(), 'Account insert should be counted as 1 statement.');
        Assert.areEqual(1, result.insertsOf(Contact.SObjectType).dmlStatements(), 'Contact insert should be counted as 1 statement.');
        Assert.areEqual(1, result.updatesOf(Account.SObjectType).dmlStatements(), 'Account update should be counted as 1 statement.');
        Assert.areEqual(3, result.dmlStatements(), 'Result should count the statements of every operation.');
        Assert.areEqual(3, result.dmlRows(), 'Result should count the records of every operation.');
    }

    @IsTest
    static void dmlStatementsAcrossCommitsWithSameIdentifier() {
        // Setup
        DML.mock('dmlMockId').allInserts();

        // Test
        Test.startTest();
        new DML().toInsert(getAccount(1)).identifier('dmlMockId').commitWork();
        new DML().toInsert(getAccount(2)).identifier('dmlMockId').commitWork();
        Test.stopTest();

        // Verify
        DML.Result result = DML.retrieveResultFor('dmlMockId');

        Assert.areEqual(2, result.insertsOf(Account.SObjectType).dmlStatements(), 'Commits with the same identifier should add up their statements.');
        Assert.areEqual(2, result.dmlStatements(), 'Result should count the statements of both commits.');
        Assert.areEqual(2, result.dmlRows(), 'Result should count the records of both commits.');
    }

    @IsTest
    static void dmlStatementsForImmediateOperation() {
        // Setup
        List<Account> accounts = new List<Account>{ getAccount(1), getAccount(2), getAccount(3) };

        DML.mock('dmlMockId').allInserts();

        // Test
        Test.startTest();
        DML.OperationResult result = new DML().chunkSize(2).identifier('dmlMockId').insertImmediately(accounts);
        Test.stopTest();

        // Verify
        Assert.areEqual(2, result.dmlStatements(), 'Immediate operation should count its statements (3 records in chunks of 2).');
    }

    @IsTest
    static void combineOnDuplicateOverridesWithNull() {
        // Setup
        Id accountId = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allUpdates();

        // Test
        Test.startTest();
        DML.Result result = new DML()
            .combineOnDuplicate()
            .toUpdate(new Account(Id = accountId, Website = 'mywebsite.com', Description = 'Combined'))
            .toUpdate(new Account(Id = accountId, Website = null))
            .identifier('dmlMockId')
            .commitWork();
        Test.stopTest();

        // Verify
        Account combinedAccount = (Account) result.updatesOf(Account.SObjectType).records()[0];

        Assert.isNull(combinedAccount.Website, 'Later registration should override the field value with null.');
        Assert.areEqual('Combined', combinedAccount.Description, 'Field set only in the earlier registration should be kept.');
    }

    @IsTest
    static void combineOnDuplicateForMultipleObjectTypes() {
        // Setup
        Id accountId = DML.randomIdGenerator.get(Account.SObjectType);
        Id contactId = DML.randomIdGenerator.get(Contact.SObjectType);

        DML.mock('dmlMockId').allUpdates();

        // Test
        Test.startTest();
        DML.Result result = new DML()
            .combineOnDuplicate()
            .toUpdate(new Account(Id = accountId, Website = 'mywebsite.com'))
            .toUpdate(new Contact(Id = contactId, LastName = 'Doe'))
            .toUpdate(new Account(Id = accountId, Description = 'Combined'))
            .toUpdate(new Contact(Id = contactId, Department = 'Sales'))
            .identifier('dmlMockId')
            .commitWork();
        Test.stopTest();

        // Verify
        Account combinedAccount = (Account) result.updatesOf(Account.SObjectType).records()[0];
        Contact combinedContact = (Contact) result.updatesOf(Contact.SObjectType).records()[0];

        Assert.areEqual(1, result.updatesOf(Account.SObjectType).records().size(), 'Accounts should be combined into one.');
        Assert.areEqual(1, result.updatesOf(Contact.SObjectType).records().size(), 'Contacts should be combined into one.');
        Assert.areEqual('mywebsite.com', combinedAccount.Website, 'Account field set only in the earlier registration should be kept.');
        Assert.areEqual('Combined', combinedAccount.Description, 'Account field from the later registration should be added.');
        Assert.areEqual('Doe', combinedContact.LastName, 'Contact field set only in the earlier registration should be kept.');
        Assert.areEqual('Sales', combinedContact.Department, 'Contact field from the later registration should be added.');
    }

    @IsTest
    static void combineOnDuplicateAcrossRegistrationMethods() {
        // Setup
        Id accountId = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allUpdates();

        // Test
        Test.startTest();
        DML.Result result = new DML()
            .combineOnDuplicate()
            .toUpdate(new Account(Id = accountId, Description = 'Combined'))
            .toUpdate(DML.Record(accountId).with(Account.Website, 'mywebsite.com'))
            .toUpdate(new List<Account>{ new Account(Id = accountId, Phone = '123456789') })
            .toUpdate(DML.Records(new List<Account>{ new Account(Id = accountId) }).with(Account.Fax, '987654321'))
            .identifier('dmlMockId')
            .commitWork();
        Test.stopTest();

        // Verify
        DML.OperationResult operationResult = result.updatesOf(Account.SObjectType);
        Account combinedAccount = (Account) operationResult.records()[0];

        Assert.areEqual(1, operationResult.records().size(), 'Records should be combined into one.');
        Assert.areEqual('Combined', combinedAccount.Description, 'Field registered with an SObject should be kept.');
        Assert.areEqual('mywebsite.com', combinedAccount.Website, 'Field registered with DML.Record should be added.');
        Assert.areEqual('123456789', combinedAccount.Phone, 'Field registered with a list should be added.');
        Assert.areEqual('987654321', combinedAccount.Fax, 'Field registered with DML.Records should be added.');
    }

    @IsTest
    static void customOperationOrderWithCombineOnDuplicate() {
        // Setup
        Id accountId = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allUpdates();

        // Test
        Test.startTest();
        DML.Result result = new DML(new List<DML.OperationType>{ DML.OperationType.UPDATE_DML })
            .combineOnDuplicate()
            .toUpdate(new Account(Id = accountId, Website = 'mywebsite.com'))
            .toUpdate(new Account(Id = accountId, Description = 'Combined'))
            .identifier('dmlMockId')
            .commitWork();
        Test.stopTest();

        // Verify
        Account combinedAccount = (Account) result.updatesOf(Account.SObjectType).records()[0];

        Assert.areEqual(1, result.updatesOf(Account.SObjectType).records().size(), 'Records should be combined into one.');
        Assert.areEqual('mywebsite.com', combinedAccount.Website, 'Field set only in the earlier registration should be kept.');
        Assert.areEqual('Combined', combinedAccount.Description, 'Field from the later registration should be added.');
    }

    @IsTest
    static void customOperationOrderSameRecordTwice() {
        // Setup
        Id accountId = DML.randomIdGenerator.get(Account.SObjectType);

        DmlException expectedException = null;

        // Test
        Test.startTest();
        try {
            new DML(new List<DML.OperationType>{ DML.OperationType.UPDATE_DML })
                .toUpdate(new Account(Id = accountId, Website = 'mywebsite.com'))
                .toUpdate(new Account(Id = accountId, Description = 'Combined'));
        } catch (DmlException e) {
            expectedException = e;
        }
        Test.stopTest();

        // Verify
        Assert.isNotNull(expectedException, 'Expected exception to be thrown.');
        Assert.areEqual(
            'Duplicate records found during registration. Fix the code or use the combineOnDuplicate() method.',
            expectedException.getMessage(),
            'Expected exception message should be thrown.'
        );
    }

    @IsTest
    static void toDeleteAndToHardDeleteInOneCommitWithMocking() {
        // Setup
        Account account1 = new Account(Id = DML.randomIdGenerator.get(Account.SObjectType));
        Account account2 = new Account(Id = DML.randomIdGenerator.get(Account.SObjectType));

        DML.mock('dmlMockId').allDeletes();

        // Test
        Test.startTest();
        DML.Result result = new DML().toDelete(account1).toHardDelete(account2).identifier('dmlMockId').commitWork();
        Test.stopTest();

        // Verify
        Assert.areEqual(2, result.deletesOf(Account.SObjectType).records().size(), 'Deleted operation result should contain both records.');
        Assert.areEqual(3, result.deletesOf(Account.SObjectType).dmlStatements(), 'Delete should count 1 statement and hard delete 2 statements.');
    }

    @IsTest
    static void toUpsertByIdAndByExternalIdFieldInOneCommitWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        Account account2 = getAccount(2);

        DML.mock('dmlMockId').allUpserts();

        // Test
        Test.startTest();
        DML.Result result = new DML().toUpsert(account1).toUpsert(account2, Account.Name).identifier('dmlMockId').commitWork();
        Test.stopTest();

        // Verify
        Assert.areEqual(2, result.upsertsOf(Account.SObjectType).records().size(), 'Upserted operation result should contain both records.');
        Assert.areEqual(2, result.upsertsOf(Account.SObjectType).dmlStatements(), 'Upserts matched by different fields should be executed in separate statements.');
    }

    @IsTest
    static void toMergeWithMultipleMasterRecordsWithMocking() {
        // Setup
        Account masterAccount1 = new Account(Id = DML.randomIdGenerator.get(Account.SObjectType));
        Account masterAccount2 = new Account(Id = DML.randomIdGenerator.get(Account.SObjectType));
        Account duplicateAccount1 = new Account(Id = DML.randomIdGenerator.get(Account.SObjectType));
        Account duplicateAccount2 = new Account(Id = DML.randomIdGenerator.get(Account.SObjectType));
        Account duplicateAccount3 = new Account(Id = DML.randomIdGenerator.get(Account.SObjectType));

        DML.mock('dmlMockId').allMerges();

        // Test
        Test.startTest();
        DML.Result result = new DML()
            .toMerge(masterAccount1, duplicateAccount1)
            .toMerge(masterAccount2, duplicateAccount2)
            .toMerge(masterAccount1, duplicateAccount3)
            .identifier('dmlMockId')
            .commitWork();
        Test.stopTest();

        // Verify
        Assert.areEqual(3, result.mergesOf(Account.SObjectType).records().size(), 'Merged operation result should contain all duplicate records.');
        Assert.areEqual(2, result.mergesOf(Account.SObjectType).dmlStatements(), 'Duplicates of the same master record should be merged in one statement.');
    }

    @IsTest
    static void operationIdIsSharedWithinOperation() {
        // Setup
        DML.mock('dmlMockId').allDmls();

        // Test
        Test.startTest();
        DML.Committable db = new DML().identifier('dmlMockId');

        String firstInsertOperationId = db.insertImmediately(getAccount(1)).operationId();
        String secondInsertOperationId = db.insertImmediately(getAccount(2)).operationId();
        String registeredInsertOperationId = db.toInsert(getAccount(3)).commitWork().insertsOf(Account.SObjectType).operationId();
        String upsertOperationId = db.upsertImmediately(getAccount(4)).operationId();
        Test.stopTest();

        // Verify
        Assert.areEqual(firstInsertOperationId, secondInsertOperationId, 'Immediate operations of the same type and object should share the operation id.');
        Assert.areEqual(firstInsertOperationId, registeredInsertOperationId, 'Registered operation of the same type and object should share the operation id.');
        Assert.areNotEqual(firstInsertOperationId, upsertOperationId, 'Operation of another type should have its own operation id.');
    }

    @IsTest
    static void toUpdateSameRecordAfterCommitWithMocking() {
        // Setup
        Id accountId = DML.randomIdGenerator.get(Account.SObjectType);

        DML.mock('dmlMockId').allUpdates();

        // Test
        Test.startTest();
        DML.Committable db = new DML().identifier('dmlMockId');

        DML.Result firstResult = db.toUpdate(new Account(Id = accountId, Name = 'Test Account 1')).commitWork();
        DML.Result secondResult = db.toUpdate(new Account(Id = accountId, Name = 'Test Account 2')).commitWork();
        Test.stopTest();

        // Verify
        List<SObject> firstRecords = firstResult.updatesOf(Account.SObjectType).records();
        List<SObject> secondRecords = secondResult.updatesOf(Account.SObjectType).records();

        Assert.areEqual(1, firstRecords.size(), 'First commit should contain the record registered before it.');
        Assert.areEqual(1, secondRecords.size(), 'Second commit should contain only the record registered after the first commit.');
        Assert.areEqual('Test Account 1', ((Account) firstRecords[0]).Name, 'First commit should keep its own record.');
        Assert.areEqual('Test Account 2', ((Account) secondRecords[0]).Name, 'Record registered after the first commit should not be combined with the committed one.');
    }

    @IsTest
    static void toInsertSingleRecordWhenIdIsBlankWithMocking() {
        // Setup
        Account newAccount = getAccount(1);
        newAccount.put('Id', '');

        DML.mock('dmlMockId').allInserts();

        // Test
        Test.startTest();
        DML.Result result = new DML().toInsert(newAccount).identifier('dmlMockId').commitWork();
        Test.stopTest();

        // Verify
        Assert.areEqual(1, result.insertsOf(Account.SObjectType).successes().size(), 'Record with a blank Id should be inserted as a new record.');
        Assert.isTrue(String.isNotBlank(newAccount.Id), 'Inserted record should have an Id.');
    }

    @IsTest
    static void toUpsertMultipleRecordsWhenIdIsBlankWithMocking() {
        // Setup
        Account account1 = getAccount(1);
        Account account2 = getAccount(2);
        account1.put('Id', '');
        account2.put('Id', '');

        DML.mock('dmlMockId').allUpserts();

        // Test
        Test.startTest();
        DML.Result result = new DML().toUpsert(account1).toUpsert(account2).identifier('dmlMockId').commitWork();
        Test.stopTest();

        // Verify
        Assert.areEqual(2, result.upsertsOf(Account.SObjectType).successes().size(), 'Records with a blank Id should not be treated as duplicates.');
    }

    public class TestLogger implements DML.Logger {
        private DML.OperationResult capturedResult;

        public void log(DML.OperationResult result) {
            capturedResult = result;
        }
    }

    public class MyHook implements DML.Hook {
        private Boolean beforeCalled = false;
        private Boolean afterCalled = false;

        public void before() {
            beforeCalled = true;
        }

        public void after(DML.Result result) {
            afterCalled = true;

            Assert.isNotNull(result, 'Result should not be null.');
        }
    }

    // HELPERS

    static Account getAccount(Integer index) {
        return new Account(Name = 'Test Account ' + index);
    }

    static Contact getContact(Integer index) {
        return new Contact(FirstName = 'Test ' + index, LastName = 'Contact ' + index);
    }

    static Opportunity getOpportunity(Integer index) {
        return new Opportunity(Name = 'Test Opportunity ' + index, CloseDate = Date.today(), StageName = 'Prospecting');
    }

    static Lead getLead(Integer index) {
        return new Lead(FirstName = 'Test ' + index, LastName = 'Lead ' + index, Company = 'Test Company ' + index);
    }

    static Case getCase(Integer index) {
        return new Case(Status = 'New', Origin = 'Web', Subject = 'Test ' + index);
    }

    static Asset getAsset(Integer index) {
        return new Asset(Name = 'Test Asset ' + index);
    }

    @SuppressWarnings('PMD.AvoidNonRestrictiveQueries')
    static List<Account> getAccounts() {
        return [SELECT Id, Name FROM Account];
    }

    static User minimumAccessUser() {
        return new User(
            Alias = 'newUser',
            Email = 'newuser@testorg.com',
            EmailEncodingKey = 'UTF-8',
            LastName = 'Testing',
            LanguageLocaleKey = 'en_US',
            LocaleSidKey = 'en_US',
            Profile = new Profile(Name = 'Minimum Access - Salesforce'),
            TimeZoneSidKey = 'America/Los_Angeles',
            UserName = 'btcdmllibuser@testorg.com'
        );
    }
}
