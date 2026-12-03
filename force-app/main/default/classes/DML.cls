/**
 * Copyright (c) 2026 Beyond The Cloud Sp. z o.o. (BeyondTheCloud.Dev)
 * Licensed under the MIT License (https://github.com/beyond-the-cloud-dev/dml-lib/blob/main/LICENSE)
 *
 * v4.2.0
 *
 * PMD False Positives:
 * - MethodNamingConventions: Some methods are uppercase to indicate that they are "constructors" of other internal classes
 * - ApexDoc - ApexDoc is not needed, code is self-explanatory
 * - CyclomaticComplexity: It is a library and we tried to put everything into ONE class
 * - CognitiveComplexity: It is a library and we tried to put everything into ONE class
 * - ExcessivePublicCount: It is a library and we tried to put everything into ONE class
 * - FieldDeclarationsShouldBeAtStart: The most important methods and interfaces are at the top of the class
 * - AvoidDebugStatements: Debug statements are used for debugging purposes
 * - OperationWithLimitsInLoop: DMLs are executed by SObject OperationType and the loop is through different types
 * - ApexCRUDViolation: DMLs are executed by User Mode or System Mode
 * - ExcessiveClassLength: The class is a library and we tried to put everything into ONE class
 * - NcssTypeCount: The class is a library and we tried to put everything into ONE class
 * - PropertyNamingConventions: Some properties are PascalCase to indicate that they are "constructors" of other internal classes
 * - FieldNamingConventions: Some fields have non-standard naming conventions on purpose
 * - AvoidGlobalModifier - DML has package version
 **/
@SuppressWarnings(
    'PMD.MethodNamingConventions,PMD.ApexDoc,PMD.CyclomaticComplexity,PMD.CognitiveComplexity,PMD.ExcessivePublicCount,PMD.FieldDeclarationsShouldBeAtStart,PMD.AvoidDebugStatements,PMD.OperationWithLimitsInLoop,PMD.ApexCRUDViolation,PMD.ExcessiveClassLength,PMD.NcssTypeCount,PMD.PropertyNamingConventions,PMD.FieldNamingConventions,PMD.AvoidGlobalModifier'
)
@NamespaceAccessible
public inherited sharing class DML implements Committable {
    @NamespaceAccessible
    public static Committable Shared {
        get {
            if (Shared == null) {
                Shared = new DML();
            }
            return Shared;
        }
        private set;
    }

    @NamespaceAccessible
    public static Record Record(SObject record) {
        return new DmlRecord(record);
    }

    @NamespaceAccessible
    public static Record Record(Id recordId) {
        return new DmlRecord(recordId);
    }

    @NamespaceAccessible
    public static Records Records(List<SObject> records) {
        return new DmlRecords(records);
    }

    @NamespaceAccessible
    public static Records Records(Iterable<Id> recordIds) {
        return new DmlRecords(recordIds);
    }

    @NamespaceAccessible
    public interface Committable {
        // Insert
        Committable toInsert(SObject record);
        Committable toInsert(DML.Record record);
        Committable toInsert(List<SObject> records);
        Committable toInsert(DML.Records records);
        // Update
        Committable toUpdate(SObject record);
        Committable toUpdate(DML.Record record);
        Committable toUpdate(List<SObject> records);
        Committable toUpdate(DML.Records records);
        // Upsert
        Committable toUpsert(SObject record);
        Committable toUpsert(SObject record, SObjectField externalIdField);
        Committable toUpsert(DML.Record record);
        Committable toUpsert(List<SObject> records);
        Committable toUpsert(List<SObject> records, SObjectField externalIdField);
        Committable toUpsert(DML.Records records);
        // Delete
        Committable toDelete(Id recordId);
        Committable toDelete(SObject record);
        Committable toDelete(Iterable<Id> recordIds);
        Committable toDelete(List<SObject> records);
        // Hard Delete
        Committable toHardDelete(Id recordId);
        Committable toHardDelete(SObject record);
        Committable toHardDelete(Iterable<Id> recordIds);
        Committable toHardDelete(List<SObject> records);
        // Undelete
        Committable toUndelete(Id recordId);
        Committable toUndelete(SObject record);
        Committable toUndelete(Iterable<Id> recordIds);
        Committable toUndelete(List<SObject> records);
        // Merge
        Committable toMerge(SObject mergeToRecord, SObject duplicatedRecord);
        Committable toMerge(SObject mergeToRecord, List<SObject> duplicateRecords);
        Committable toMerge(SObject mergeToRecord, Id duplicatedRecordId);
        Committable toMerge(SObject mergeToRecord, Iterable<Id> duplicatedRecordIds);
        // Platform Event
        Committable toPublish(SObject record);
        Committable toPublish(List<SObject> records);
        // Immediate Insert
        OperationResult insertImmediately(SObject record);
        OperationResult insertImmediately(DML.Record record);
        OperationResult insertImmediately(List<SObject> records);
        OperationResult insertImmediately(DML.Records records);
        // Immediate Update
        OperationResult updateImmediately(SObject record);
        OperationResult updateImmediately(DML.Record record);
        OperationResult updateImmediately(List<SObject> records);
        OperationResult updateImmediately(DML.Records records);
        // Immediate Upsert
        OperationResult upsertImmediately(SObject record);
        OperationResult upsertImmediately(DML.Record record);
        OperationResult upsertImmediately(List<SObject> records);
        OperationResult upsertImmediately(DML.Records records);
        // Immediate Delete
        OperationResult deleteImmediately(Id recordId);
        OperationResult deleteImmediately(SObject record);
        OperationResult deleteImmediately(Iterable<Id> recordIds);
        OperationResult deleteImmediately(List<SObject> records);
        // Immediate Undelete
        OperationResult undeleteImmediately(Id recordId);
        OperationResult undeleteImmediately(SObject record);
        OperationResult undeleteImmediately(Iterable<Id> recordIds);
        OperationResult undeleteImmediately(List<SObject> records);
        // Immediate Publish
        OperationResult publishImmediately(SObject record);
        OperationResult publishImmediately(List<SObject> records);
        // Mocking
        Committable identifier(String dmlIdentifier); // used for mocking and tracking results
        // Debug
        void preview();
        // Field Level Security
        Committable userMode();
        Committable systemMode();
        Committable accessMode(System.AccessLevel accessMode);
        // Sharing Mode
        Committable withSharing();
        Committable withoutSharing();
        // Other configs
        Committable allowPartialSuccess();
        Committable skipDuplicateRules();
        Committable includeOperationIdInErrorMessage();
        Committable options(Database.DmlOptions options);
        Committable chunkSize(Integer chunkSize);
        Committable discardWork();
        Committable commitHook(DML.Hook callback);
        Committable combineOnDuplicate();
        // Save
        Result dryRun();
        Result commitWork();
        Result commitTransaction(); // make a savepoint and rollback on exception
    }

    @NamespaceAccessible
    public interface Record {
        Record with(SObjectField field, Object value);
        Record withRelationship(SObjectField targetField, SObject relatedRecord);
        Record withRelationship(SObjectField targetField, SObjectField relatedObjectExternalIdField, Object relatedRecordExternalId);

        // for internal use only
        EnhancedRecord get();
        SObjectType getSObjectType();
    }

    @NamespaceAccessible
    public interface Records {
        Records with(SObjectField field, Object value);
        Records withRelationship(SObjectField targetField, SObject relatedRecord);
        Records withRelationship(SObjectField targetField, SObjectField relatedObjectExternalIdField, Object relatedRecordExternalId);

        // for internal use only
        List<Record> get();
        SObjectType getSObjectType();
    }

    @NamespaceAccessible
    public interface Result {
        List<OperationResult> all();
        // Per Operation
        List<OperationResult> inserts();
        List<OperationResult> updates();
        List<OperationResult> upserts();
        List<OperationResult> deletes();
        List<OperationResult> undeletes();
        List<OperationResult> merges();
        List<OperationResult> events();
        // Per Object OperationType
        OperationResult insertsOf(SObjectType objectType);
        OperationResult updatesOf(SObjectType objectType);
        OperationResult upsertsOf(SObjectType objectType);
        OperationResult deletesOf(SObjectType objectType);
        OperationResult undeletesOf(SObjectType objectType);
        OperationResult mergesOf(SObjectType objectType);
        OperationResult eventsOf(SObjectType objectType);
        // Failures
        Boolean hasFailures();
        List<SObject> failures();
        List<Error> errors();
        // Usage
        Integer dmlStatements();
        Integer dmlRows();
    }

    @NamespaceAccessible
    public interface OperationResult {
        // Metadata
        DML.OperationType operationType();
        SObjectType objectType();
        String operationId();
        Boolean hasFailures();
        // Errors
        List<Error> errors();
        Exception exception(); // null unless the whole operation threw
        // Records
        List<SObject> records();
        List<SObject> successes();
        List<SObject> failures();
        // Details
        List<RecordResult> recordResults();
        // Usage
        Integer dmlStatements();
    }

    @NamespaceAccessible
    public interface RecordResult {
        Id id();
        SObject record();
        Boolean isSuccess();
        List<Error> errors();
    }

    @NamespaceAccessible
    public interface Error {
        String message();
        System.StatusCode statusCode();
        List<String> fields();
    }

    // Mocking

    @NamespaceAccessible
    public static DML.Mockable mock(String dmlIdentifier) {
        if (!mockByDmlIdentifier.containsKey(dmlIdentifier)) {
            mockByDmlIdentifier.put(dmlIdentifier, new DmlMock());
        }
        return mockByDmlIdentifier.get(dmlIdentifier);
    }

    @NamespaceAccessible
    public static DML.Result retrieveResultFor(String dmlIdentifier) {
        return resultByDmlIdentifier.get(dmlIdentifier) ?? new DmlResult();
    }

    @NamespaceAccessible
    public interface Mockable {
        Mockable allDmls();
        // Per Operation
        Mockable allInserts();
        Mockable allUpdates();
        Mockable allUpserts();
        Mockable allDeletes();
        Mockable allUndeletes();
        Mockable allMerges();
        Mockable allPublishes();
        // Per Object OperationType
        Mockable insertsFor(SObjectType objectType);
        Mockable updatesFor(SObjectType objectType);
        Mockable upsertsFor(SObjectType objectType);
        Mockable deletesFor(SObjectType objectType);
        Mockable undeletesFor(SObjectType objectType);
        Mockable mergesFor(SObjectType objectType);
        Mockable publishesFor(SObjectType objectType);
        // Errors
        Mockable exceptionOnInserts();
        Mockable exceptionOnUpdates();
        Mockable exceptionOnUpserts();
        Mockable exceptionOnDeletes();
        Mockable exceptionOnUndeletes();
        Mockable exceptionOnMerges();
        Mockable exceptionOnPublishes();
        // Per Operation Type Per Object Type
        Mockable exceptionOnInsertsFor(SObjectType objectType);
        Mockable exceptionOnUpdatesFor(SObjectType objectType);
        Mockable exceptionOnUpsertsFor(SObjectType objectType);
        Mockable exceptionOnDeletesFor(SObjectType objectType);
        Mockable exceptionOnUndeletesFor(SObjectType objectType);
        Mockable exceptionOnMergesFor(SObjectType objectType);
        Mockable exceptionOnPublishesFor(SObjectType objectType);
    }

    // Hooks

    @NamespaceAccessible
    public interface Hook {
        void before();
        void after(Result result);
    }

    // Logger

    @NamespaceAccessible
    public interface Logger {
        void log(OperationResult result);
    }

    // Implementation

    @NamespaceAccessible
    public enum OperationType {
        INSERT_DML,
        UPSERT_DML,
        UPDATE_DML,
        MERGE_DML,
        DELETE_DML,
        UNDELETE_DML,
        PUBLISH_DML
    }

    private Configuration configuration;
    private OperationsStorage operationsStorage;

    private Orchestrator orchestrator;

    private Hook hook;

    private static Boolean isLoggerInitialized = false;

    @TestVisible
    private static final RandomIdGenerator randomIdGenerator = new RandomIdGenerator();
    private static final Map<String, DmlResult> resultByDmlIdentifier = new Map<String, DmlResult>();
    private static final Map<String, DmlMock> mockByDmlIdentifier = new Map<String, DmlMock>();

    @TestVisible
    private static Logger dmlLogger {
        get {
            if (!isLoggerInitialized) {
                String className = DML.class.getName(); // 'DML' or 'btcdev.DML' when namespaced
                String namespacePrefix = className.contains('.') ? className.substringBefore('.') : null;

                List<ApexTypeImplementor> implementors = [
                    SELECT ClassName, ClassNamespacePrefix
                    FROM ApexTypeImplementor
                    WHERE InterfaceName = 'DML.Logger' AND InterfaceNamespacePrefix = :namespacePrefix AND IsConcrete = TRUE
                    WITH SYSTEM_MODE
                    LIMIT 1
                ];

                if (!implementors.isEmpty()) {
                    Object loggerInstance = Type.forName(implementors[0].ClassNamespacePrefix, implementors[0].ClassName)?.newInstance();
                    dmlLogger = loggerInstance instanceof Logger ? (Logger) loggerInstance : null;
                }

                isLoggerInitialized = true;
            }

            return dmlLogger;
        }
        private set;
    }

    @NamespaceAccessible
    public DML() {
        this.configuration = new Configuration();
        this.operationsStorage = new OperationsStorage(this.configuration);
        this.orchestrator = new DefaultOrchestrator(this.configuration);
    }

    @NamespaceAccessible
    public DML(List<DML.OperationType> operationOrder) {
        this.configuration = new Configuration();
        this.configuration.customOperationOrder = operationOrder;
        this.operationsStorage = new OperationsStorage(this.configuration);
        this.orchestrator = new CustomOrderOrchestrator(this.configuration);
    }

    // Insert

    @NamespaceAccessible
    public Committable toInsert(SObject record) {
        return this.register(this.operationsStorage.insertOperation(record?.getSObjectType()), new EnhancedRecord(record));
    }

    @NamespaceAccessible
    public Committable toInsert(Record record) {
        return this.register(this.operationsStorage.insertOperation(record.getSObjectType()), record.get());
    }

    @NamespaceAccessible
    public Committable toInsert(List<SObject> records) {
        return this.toInsert(Records(records));
    }

    @NamespaceAccessible
    public Committable toInsert(Records records) {
        return this.register(this.operationsStorage.insertOperation(records.getSObjectType()), records);
    }

    @NamespaceAccessible
    public OperationResult insertImmediately(SObject record) {
        return this.insertImmediately(Record(record));
    }

    @NamespaceAccessible
    public OperationResult insertImmediately(Record record) {
        return this.executeImmediately(this.operationsStorage.insertOperation(record.getSObjectType()), record);
    }

    @NamespaceAccessible
    public OperationResult insertImmediately(List<SObject> records) {
        return this.insertImmediately(Records(records));
    }

    @NamespaceAccessible
    public OperationResult insertImmediately(Records records) {
        return this.executeImmediately(this.operationsStorage.insertOperation(records.getSObjectType()), records);
    }

    // Update

    @NamespaceAccessible
    public Committable toUpdate(SObject record) {
        return this.register(this.operationsStorage.updateOperation(record?.getSObjectType()), new EnhancedRecord(record));
    }

    @NamespaceAccessible
    public Committable toUpdate(Record record) {
        return this.register(this.operationsStorage.updateOperation(record.getSObjectType()), record.get());
    }

    @NamespaceAccessible
    public Committable toUpdate(List<SObject> records) {
        return this.toUpdate(Records(records));
    }

    @NamespaceAccessible
    public Committable toUpdate(Records records) {
        return this.register(this.operationsStorage.updateOperation(records.getSObjectType()), records);
    }

    @NamespaceAccessible
    public OperationResult updateImmediately(SObject record) {
        return this.updateImmediately(Record(record));
    }

    @NamespaceAccessible
    public OperationResult updateImmediately(Record record) {
        return this.executeImmediately(this.operationsStorage.updateOperation(record.getSObjectType()), record);
    }

    @NamespaceAccessible
    public OperationResult updateImmediately(List<SObject> records) {
        return this.updateImmediately(Records(records));
    }

    @NamespaceAccessible
    public OperationResult updateImmediately(Records records) {
        return this.executeImmediately(this.operationsStorage.updateOperation(records.getSObjectType()), records);
    }

    // Upsert

    @NamespaceAccessible
    public Committable toUpsert(SObject record) {
        return this.register(this.operationsStorage.upsertOperation(record?.getSObjectType(), null), new EnhancedRecord(record));
    }

    @NamespaceAccessible
    public Committable toUpsert(SObject record, SObjectField externalIdField) {
        return this.register(this.operationsStorage.upsertOperation(record.getSObjectType(), externalIdField), new EnhancedRecord(record));
    }

    @NamespaceAccessible
    public Committable toUpsert(Record record) {
        return this.register(this.operationsStorage.upsertOperation(record.getSObjectType(), null), record.get());
    }

    @NamespaceAccessible
    public Committable toUpsert(List<SObject> records) {
        return this.toUpsert(Records(records));
    }

    @NamespaceAccessible
    public Committable toUpsert(List<SObject> records, SObjectField externalIdField) {
        Records dmlRecords = Records(records);
        return this.register(this.operationsStorage.upsertOperation(dmlRecords.getSObjectType(), externalIdField), dmlRecords);
    }

    @NamespaceAccessible
    public Committable toUpsert(Records records) {
        return this.register(this.operationsStorage.upsertOperation(records.getSObjectType(), null), records);
    }

    @NamespaceAccessible
    public OperationResult upsertImmediately(SObject record) {
        return this.upsertImmediately(Record(record));
    }

    @NamespaceAccessible
    public OperationResult upsertImmediately(Record record) {
        return this.executeImmediately(this.operationsStorage.upsertOperation(record.getSObjectType(), null), record);
    }

    @NamespaceAccessible
    public OperationResult upsertImmediately(List<SObject> records) {
        return this.upsertImmediately(Records(records));
    }

    @NamespaceAccessible
    public OperationResult upsertImmediately(Records records) {
        return this.executeImmediately(this.operationsStorage.upsertOperation(records.getSObjectType(), null), records);
    }

    // Delete

    @NamespaceAccessible
    public Committable toDelete(Id recordId) {
        return this.toDelete(Record(recordId).get());
    }

    @NamespaceAccessible
    public Committable toDelete(SObject record) {
        return this.toDelete(new EnhancedRecord(record));
    }

    private Committable toDelete(EnhancedRecord enhancedRecord) {
        return this.register(this.operationsStorage.deleteOperation(enhancedRecord.getSObjectType()), enhancedRecord);
    }

    @NamespaceAccessible
    public Committable toDelete(Iterable<Id> recordIds) {
        return this.toDelete(Records(recordIds));
    }

    @NamespaceAccessible
    public Committable toDelete(List<SObject> records) {
        return this.toDelete(Records(records));
    }

    private Committable toDelete(Records records) {
        return this.register(this.operationsStorage.deleteOperation(records.getSObjectType()), records);
    }

    @NamespaceAccessible
    public OperationResult deleteImmediately(Id recordId) {
        return this.deleteImmediately(Record(recordId));
    }

    @NamespaceAccessible
    public OperationResult deleteImmediately(SObject record) {
        return this.deleteImmediately(Record(record));
    }

    private OperationResult deleteImmediately(Record record) {
        return this.executeImmediately(this.operationsStorage.deleteOperation(record.getSObjectType()), record);
    }

    @NamespaceAccessible
    public OperationResult deleteImmediately(Iterable<Id> recordIds) {
        return this.deleteImmediately(Records(recordIds));
    }

    @NamespaceAccessible
    public OperationResult deleteImmediately(List<SObject> records) {
        return this.deleteImmediately(Records(records));
    }

    private OperationResult deleteImmediately(Records records) {
        return this.executeImmediately(this.operationsStorage.deleteOperation(records.getSObjectType()), records);
    }

    // Hard Delete

    @NamespaceAccessible
    public Committable toHardDelete(Id recordId) {
        Record dmlRecord = Record(recordId);
        return this.register(this.operationsStorage.hardDeleteOperation(dmlRecord.getSObjectType()), dmlRecord.get());
    }

    @NamespaceAccessible
    public Committable toHardDelete(SObject record) {
        return this.register(this.operationsStorage.hardDeleteOperation(record?.getSObjectType()), new EnhancedRecord(record));
    }

    @NamespaceAccessible
    public Committable toHardDelete(Iterable<Id> recordIds) {
        Records dmlRecords = Records(recordIds);
        return this.register(this.operationsStorage.hardDeleteOperation(dmlRecords.getSObjectType()), dmlRecords);
    }

    @NamespaceAccessible
    public Committable toHardDelete(List<SObject> records) {
        Records dmlRecords = Records(records);
        return this.register(this.operationsStorage.hardDeleteOperation(dmlRecords.getSObjectType()), dmlRecords);
    }

    // Undelete

    @NamespaceAccessible
    public Committable toUndelete(Id recordId) {
        return this.toUndelete(Record(recordId).get());
    }

    @NamespaceAccessible
    public Committable toUndelete(SObject record) {
        return this.toUndelete(new EnhancedRecord(record));
    }

    private Committable toUndelete(EnhancedRecord enhancedRecord) {
        return this.register(this.operationsStorage.undeleteOperation(enhancedRecord.getSObjectType()), enhancedRecord);
    }

    @NamespaceAccessible
    public Committable toUndelete(Iterable<Id> recordIds) {
        return this.toUndelete(Records(recordIds));
    }

    @NamespaceAccessible
    public Committable toUndelete(List<SObject> records) {
        return this.toUndelete(Records(records));
    }

    private Committable toUndelete(Records records) {
        return this.register(this.operationsStorage.undeleteOperation(records.getSObjectType()), records);
    }

    @NamespaceAccessible
    public OperationResult undeleteImmediately(Id recordId) {
        return this.undeleteImmediately(Record(recordId));
    }

    @NamespaceAccessible
    public OperationResult undeleteImmediately(SObject record) {
        return this.undeleteImmediately(Record(record));
    }

    private OperationResult undeleteImmediately(Record record) {
        return this.executeImmediately(this.operationsStorage.undeleteOperation(record.getSObjectType()), record);
    }

    @NamespaceAccessible
    public OperationResult undeleteImmediately(Iterable<Id> recordIds) {
        return this.undeleteImmediately(Records(recordIds));
    }

    @NamespaceAccessible
    public OperationResult undeleteImmediately(List<SObject> records) {
        return this.undeleteImmediately(Records(records));
    }

    private OperationResult undeleteImmediately(Records records) {
        return this.executeImmediately(this.operationsStorage.undeleteOperation(records.getSObjectType()), records);
    }

    // Merge

    @NamespaceAccessible
    public Committable toMerge(SObject mergeToRecord, SObject duplicatedRecord) {
        return this.toMerge(mergeToRecord, new EnhancedRecord(duplicatedRecord));
    }

    @NamespaceAccessible
    public Committable toMerge(SObject mergeToRecord, Id duplicatedRecordId) {
        return this.toMerge(mergeToRecord, Record(duplicatedRecordId).get());
    }

    private Committable toMerge(SObject mergeToRecord, EnhancedRecord duplicatedRecord) {
        return this.register(this.operationsStorage.mergeOperation(Record(mergeToRecord)), duplicatedRecord);
    }

    @NamespaceAccessible
    public Committable toMerge(SObject mergeToRecord, List<SObject> duplicateRecords) {
        return this.toMerge(mergeToRecord, Records(duplicateRecords));
    }

    @NamespaceAccessible
    public Committable toMerge(SObject mergeToRecord, Iterable<Id> duplicatedRecordIds) {
        return this.toMerge(mergeToRecord, Records(duplicatedRecordIds));
    }

    private Committable toMerge(SObject mergeToRecord, Records duplicateRecords) {
        return this.register(this.operationsStorage.mergeOperation(Record(mergeToRecord)), duplicateRecords);
    }

    // Platform Event

    @NamespaceAccessible
    public Committable toPublish(SObject record) {
        return this.register(this.operationsStorage.publishOperation(record?.getSObjectType()), new EnhancedRecord(record));
    }

    @NamespaceAccessible
    public Committable toPublish(List<SObject> records) {
        Records dmlRecords = Records(records);
        return this.register(this.operationsStorage.publishOperation(dmlRecords.getSObjectType()), dmlRecords);
    }

    @NamespaceAccessible
    public OperationResult publishImmediately(SObject record) {
        Record dmlRecord = Record(record);
        return this.executeImmediately(this.operationsStorage.publishOperation(dmlRecord.getSObjectType()), dmlRecord);
    }

    @NamespaceAccessible
    public OperationResult publishImmediately(List<SObject> records) {
        Records dmlRecords = Records(records);
        return this.executeImmediately(this.operationsStorage.publishOperation(dmlRecords.getSObjectType()), dmlRecords);
    }

    // Helpers

    private OperationResult executeImmediately(DmlOperation operation, Record record) {
        OperationResult result = operation.commitWork(new List<EnhancedRecord>{ record.get() });
        this.storeResult(result);
        return result;
    }

    private OperationResult executeImmediately(DmlOperation operation, Records records) {
        OperationResult result = operation.commitWork(records);
        this.storeResult(result);
        return result;
    }

    private Committable register(DmlOperation operation, EnhancedRecord enhancedRecord) {
        this.orchestrator.register(operation, enhancedRecord);
        return this;
    }

    private Committable register(DmlOperation operation, Records records) {
        this.orchestrator.register(operation, records);
        return this;
    }

    // Identifier

    @NamespaceAccessible
    public Committable identifier(String dmlIdentifier) {
        this.configuration.dmlIdentifier = dmlIdentifier;
        return this;
    }

    // Debug

    @NamespaceAccessible
    public void preview() {
        this.configuration.preview();
    }

    // Field Level Security

    @NamespaceAccessible
    public Committable userMode() {
        return this.accessMode(System.AccessLevel.USER_MODE);
    }

    @NamespaceAccessible
    public Committable systemMode() {
        return this.accessMode(System.AccessLevel.SYSTEM_MODE);
    }

    @NamespaceAccessible
    public Committable accessMode(System.AccessLevel accessMode) {
        this.configuration.accessMode = accessMode;
        return this;
    }

    // Sharing Mode

    @NamespaceAccessible
    public Committable withSharing() {
        this.configuration.sharingExecutor = new WithSharing();
        return this;
    }

    @NamespaceAccessible
    public Committable withoutSharing() {
        this.configuration.sharingExecutor = new WithoutSharing();
        return this;
    }

    // Other configs

    @NamespaceAccessible
    public Committable allowPartialSuccess() {
        this.configuration.allowPartialSuccess();
        return this;
    }

    @NamespaceAccessible
    public Committable skipDuplicateRules() {
        this.configuration.options.duplicateRuleHeader.allowSave = true;
        return this;
    }

    @NamespaceAccessible
    public Committable includeOperationIdInErrorMessage() {
        this.configuration.includeOperationIdInErrorMessage = true;
        return this;
    }

    @NamespaceAccessible
    public Committable combineOnDuplicate() {
        this.configuration.duplicateCombineStrategy = new MergeDuplicateStrategy();
        return this;
    }

    @NamespaceAccessible
    public Committable options(Database.DmlOptions options) {
        this.configuration.options(options);
        return this;
    }

    @NamespaceAccessible
    public Committable chunkSize(Integer chunkSize) {
        this.configuration.chunkSize = chunkSize;
        return this;
    }

    @NamespaceAccessible
    public Committable discardWork() {
        this.reset();
        return this;
    }

    // Hooks

    @NamespaceAccessible
    public Committable commitHook(Hook callback) {
        this.hook = callback;
        return this;
    }

    @NamespaceAccessible
    public Result dryRun() {
        Savepoint savePoint = Database.setSavepoint();

        try {
            DmlResult result = new DmlResult();

            this.hook?.before();

            this.orchestrator.execute(result);

            this.hook?.after(result);

            return result;
        } finally {
            Database.rollback(savePoint);
            Database.releaseSavepoint(savePoint);
        }
    }

    @NamespaceAccessible
    public Result commitWork() {
        DmlResult result = new DmlResult();

        try {
            this.hook?.before();

            this.orchestrator.execute(result);

            this.storeResult(result);

            this.hook?.after(result);
        } finally {
            this.reset();
        }

        return result;
    }

    private void storeResult(DmlResult result) {
        for (OperationResult operationResult : result.all()) {
            this.storeResult(operationResult);
        }
    }

    private void storeResult(OperationResult operationResult) {
        if (String.isBlank(this.configuration.dmlIdentifier)) {
            return;
        }

        DmlResult result = resultByDmlIdentifier.get(this.configuration.dmlIdentifier) ?? new DmlResult();
        resultByDmlIdentifier.put(this.configuration.dmlIdentifier, result.add(operationResult));
    }

    @NamespaceAccessible
    public Result commitTransaction() {
        if (!this.configuration.allOrNone) {
            throw new DmlException('commitTransaction() is not supported when allOrNone=false');
        }

        Savepoint savePoint = Database.setSavepoint();

        try {
            return this.commitWork();
        } catch (Exception e) {
            Database.rollback(savePoint);
            throw e;
        } finally {
            Database.releaseSavepoint(savePoint);
        }
    }

    private void reset() {
        if (this.configuration.customOperationOrder == null) {
            this.orchestrator = new DefaultOrchestrator(this.configuration);
            return;
        }

        this.orchestrator = new CustomOrderOrchestrator(this.configuration);
    }

    private class OperationsStorage {
        private Configuration configuration;
        private Map<String, DmlOperation> operationByBucketKey = new Map<String, DmlOperation>();

        private OperationsStorage(Configuration configuration) {
            this.configuration = configuration;
        }

        private DmlOperation insertOperation(SObjectType objectType) {
            String bucketKey = 'INSERT_DML_' + objectType?.toString();
            return this.operationByBucketKey.get(bucketKey) ?? this.add(bucketKey, new InsertOperation(objectType, this.configuration));
        }

        private DmlOperation updateOperation(SObjectType objectType) {
            String bucketKey = 'UPDATE_DML_' + objectType?.toString();
            return this.operationByBucketKey.get(bucketKey) ?? this.add(bucketKey, new UpdateOperation(objectType, this.configuration));
        }

        private DmlOperation upsertOperation(SObjectType objectType, SObjectField externalIdField) {
            String bucketKey = 'UPSERT_DML_' + objectType?.toString() + '_' + (externalIdField?.toString() ?? 'Id');
            return this.operationByBucketKey.get(bucketKey) ?? this.add(bucketKey, new UpsertOperation(objectType, this.configuration).withExternalIdField(externalIdField));
        }

        private DmlOperation deleteOperation(SObjectType objectType) {
            String bucketKey = 'DELETE_DML_' + objectType?.toString();
            return this.operationByBucketKey.get(bucketKey) ?? this.add(bucketKey, new DeleteOperation(objectType, this.configuration));
        }

        private DmlOperation hardDeleteOperation(SObjectType objectType) {
            String bucketKey = 'HARD_DELETE_DML_' + objectType?.toString();
            return this.operationByBucketKey.get(bucketKey) ?? this.add(bucketKey, new DeleteOperation(objectType, this.configuration).withHardDelete());
        }

        private DmlOperation undeleteOperation(SObjectType objectType) {
            String bucketKey = 'UNDELETE_DML_' + objectType?.toString();
            return this.operationByBucketKey.get(bucketKey) ?? this.add(bucketKey, new UndeleteOperation(objectType, this.configuration));
        }

        private DmlOperation mergeOperation(Record mergeToRecord) {
            SObjectType objectType = mergeToRecord.getSObjectType();
            String bucketKey = 'MERGE_DML_' + objectType?.toString() + '_' + mergeToRecord.get().getRecordId();
            return this.operationByBucketKey.get(bucketKey) ?? this.add(bucketKey, new MergeOperation(objectType, this.configuration, mergeToRecord));
        }

        private DmlOperation publishOperation(SObjectType objectType) {
            String bucketKey = 'PUBLISH_DML_' + objectType?.toString();
            return this.operationByBucketKey.get(bucketKey) ?? this.add(bucketKey, new PlatformEventOperation(objectType, this.configuration));
        }

        private DmlOperation add(String bucketKey, DmlOperation operation) {
            operation.bucketKey = bucketKey;
            this.operationByBucketKey.put(bucketKey, operation);
            return operation;
        }
    }

    public interface Orchestrator {
        void register(DmlOperation operation, Records records);
        void register(DmlOperation operation, EnhancedRecord enhancedRecord);
        void execute(DmlResult result);
    }

    private inherited sharing class DefaultOrchestrator implements Orchestrator {
        private final List<OperationType> DEPENDENCY_OPERATIONS = new List<OperationType>{ OperationType.INSERT_DML, OperationType.UPSERT_DML };

        private LinearOrchestrator linearOrchestrator;
        private Orchestrator dependencyOrchestrator;

        private DefaultOrchestrator(Configuration configuration) {
            this.linearOrchestrator = new LinearOrchestrator(configuration);
            this.dependencyOrchestrator = new DependencyOrchestrator(configuration);
        }

        public void register(DmlOperation operation, Records records) {
            this.route(operation).register(operation, records);
        }

        public void register(DmlOperation operation, EnhancedRecord enhancedRecord) {
            this.route(operation).register(operation, enhancedRecord);
        }

        private Orchestrator route(DmlOperation operation) {
            return this.DEPENDENCY_OPERATIONS.contains(operation.getOperationType()) ? this.dependencyOrchestrator : this.linearOrchestrator;
        }

        public void execute(DmlResult result) {
            this.dependencyOrchestrator.execute(result);
            this.linearOrchestrator.execute(result);
        }
    }

    private inherited sharing class DependencyOrchestrator implements Orchestrator {
        private Map<Id, EnhancedRecord> enhancedRecordsById = new Map<Id, EnhancedRecord>();
        private Map<String, OperationBucket> bucketByKey = new Map<String, OperationBucket>();
        private List<EnhancedRecord> enhancedRecords = new List<EnhancedRecord>();

        private OrderDependencyGraph orderDependencyGraph = new OrderDependencyGraph();
        private Configuration configuration;

        private DependencyOrchestrator(Configuration configuration) {
            this.configuration = configuration;
        }

        public void register(DmlOperation operation, Records records) {
            for (Record record : records.get()) {
                this.register(operation, record.get());
            }
        }

        public void register(DmlOperation operation, EnhancedRecord enhancedRecord) {
            enhancedRecord.setOperation(operation);

            OperationBucket operationBucket = this.bucketByKey.get(operation.bucketKey);

            if (operationBucket == null) {
                operationBucket = new OperationBucket(operation, this.configuration);
                this.bucketByKey.put(operation.bucketKey, operationBucket);
            }

            if (operationBucket.hasDuplicate(enhancedRecord)) {
                operationBucket.executeDuplicateStrategy(enhancedRecord);
                return;
            }

            operationBucket.add(enhancedRecord);
            this.enhancedRecords.add(enhancedRecord);
        }

        public void execute(DmlResult result) {
            this.addTemporaryIdsToBuildDependencyGraph();

            List<List<Id>> executionWaves = this.orderDependencyGraph.computeExecutionWaves();

            for (List<Id> waveRecordIds : executionWaves) {
                for (OperationBucket operationBucket : this.groupRecordsByOperation(waveRecordIds)) {
                    result.add(operationBucket.operation.commitWork(operationBucket.records));
                }
            }
        }

        private void addTemporaryIdsToBuildDependencyGraph() {
            for (EnhancedRecord enhancedRecord : this.enhancedRecords) {
                enhancedRecord.setTemporaryId();

                if (this.enhancedRecordsById.containsKey(enhancedRecord.getRecordId())) {
                    throw new DmlException('Duplicate records found during registration. Fix the code.');
                }

                this.enhancedRecordsById.put(enhancedRecord.getRecordId(), enhancedRecord);
            }

            for (EnhancedRecord enhancedRecord : this.enhancedRecords) {
                enhancedRecord.addToDependencyGraph(this.orderDependencyGraph);
            }
        }

        private List<OperationBucket> groupRecordsByOperation(List<Id> enhancedRecordIds) {
            Map<String, OperationBucket> bucketsByKey = new Map<String, OperationBucket>();

            for (Id enhancedRecordId : enhancedRecordIds) {
                EnhancedRecord enhancedRecord = this.enhancedRecordsById.get(enhancedRecordId);

                if (enhancedRecord == null) {
                    // record was committed without unit of work, or executeImmediately was used
                    // so it was not registered in the dependency graph
                    continue;
                }

                enhancedRecord.clearTemporaryId();

                String bucketKey = enhancedRecord.operation.bucketKey;

                if (!bucketsByKey.containsKey(bucketKey)) {
                    bucketsByKey.put(bucketKey, new OperationBucket(enhancedRecord.operation));
                }

                bucketsByKey.get(bucketKey).add(enhancedRecord);
            }

            return bucketsByKey.values();
        }
    }

    private inherited sharing class LinearOrchestrator implements Orchestrator {
        private Map<String, OperationBucket> bucketByKey = new Map<String, OperationBucket>();
        private Map<OperationType, List<OperationBucket>> bucketsByOperationType = new Map<OperationType, List<OperationBucket>>{
            OperationType.UPDATE_DML => new List<OperationBucket>(),
            OperationType.MERGE_DML => new List<OperationBucket>(),
            OperationType.DELETE_DML => new List<OperationBucket>(),
            OperationType.UNDELETE_DML => new List<OperationBucket>(),
            OperationType.PUBLISH_DML => new List<OperationBucket>()
        };

        private Configuration configuration;

        private LinearOrchestrator(Configuration configuration) {
            this.configuration = configuration;
        }

        public void register(DmlOperation operation, Records records) {
            for (Record record : records.get()) {
                this.register(operation, record.get());
            }
        }

        public void register(DmlOperation operation, EnhancedRecord enhancedRecord) {
            OperationBucket operationBucket = this.bucketByKey.get(operation.bucketKey);

            if (operationBucket == null) {
                operationBucket = new OperationBucket(operation, this.configuration);

                this.bucketByKey.put(operation.bucketKey, operationBucket);
                this.bucketsByOperationType.get(operation.getOperationType()).add(operationBucket);
            }

            if (operationBucket.hasDuplicate(enhancedRecord)) {
                operationBucket.executeDuplicateStrategy(enhancedRecord);
                return;
            }

            operationBucket.add(enhancedRecord);
        }

        public void execute(DmlResult result) {
            for (OperationType operationType : this.bucketsByOperationType.keySet()) {
                for (OperationBucket operationBucket : this.bucketsByOperationType.get(operationType)) {
                    result.add(operationBucket.operation.commitWork(operationBucket.records));
                }
            }
        }
    }

    private inherited sharing class CustomOrderOrchestrator implements Orchestrator {
        private Map<String, OperationBucket> bucketByKey = new Map<String, OperationBucket>();
        private Map<OperationType, List<OperationBucket>> bucketsByOperationType = new Map<OperationType, List<OperationBucket>>();

        private Configuration configuration;

        private CustomOrderOrchestrator(Configuration configuration) {
            this.configuration = configuration;
            this.initializeBuckets();
        }

        private void initializeBuckets() {
            for (DML.OperationType operationType : this.configuration.customOperationOrder) {
                if (!this.bucketsByOperationType.containsKey(operationType)) {
                    this.bucketsByOperationType.put(operationType, new List<OperationBucket>());
                }
            }
        }

        public void register(DmlOperation operation, Records records) {
            for (Record record : records.get()) {
                this.register(operation, record.get());
            }
        }

        public void register(DmlOperation operation, EnhancedRecord enhancedRecord) {
            if (!this.bucketsByOperationType.containsKey(operation.getOperationType())) {
                throw new DmlException(operation.getOperationType() + ' operation is not listed in the custom operation order.');
            }

            OperationBucket operationBucket = this.bucketByKey.get(operation.bucketKey);

            if (operationBucket == null) {
                operationBucket = new OperationBucket(operation, this.configuration);

                this.bucketByKey.put(operation.bucketKey, operationBucket);
                this.bucketsByOperationType.get(operation.getOperationType()).add(operationBucket);
            }

            if (operationBucket.hasDuplicate(enhancedRecord)) {
                operationBucket.executeDuplicateStrategy(enhancedRecord);
                return;
            }

            operationBucket.add(enhancedRecord);
        }

        public void execute(DmlResult result) {
            for (OperationType operationType : this.bucketsByOperationType.keySet()) {
                for (OperationBucket operationBucket : this.bucketsByOperationType.get(operationType)) {
                    result.add(operationBucket.operation.commitWork(operationBucket.records));
                }
            }
        }
    }

    private class OperationBucket {
        private DmlOperation operation;
        private Configuration configuration;

        private Map<Id, EnhancedRecord> recordsById = new Map<Id, EnhancedRecord>();
        private List<EnhancedRecord> records = new List<EnhancedRecord>();

        private OperationBucket(DmlOperation operation) {
            this.operation = operation;
        }

        private OperationBucket(DmlOperation operation, Configuration configuration) {
            this(operation);
            this.configuration = configuration;
        }

        private Boolean hasDuplicate(EnhancedRecord newRecord) {
            return this.recordsById.containsKey(newRecord.getRecordId());
        }

        private void executeDuplicateStrategy(EnhancedRecord newRecord) {
            EnhancedRecord existingRecord = this.recordsById.get(newRecord.getRecordId());

            this.configuration.duplicateCombineStrategy.combine(existingRecord, newRecord);
        }

        private void add(EnhancedRecord newRecord) {
            Id recordId = newRecord.getRecordId();

            this.records.add(newRecord);

            if (String.isNotBlank(recordId)) {
                this.recordsById.put(recordId, newRecord);
            }
        }
    }

    private class DmlResult implements Result {
        private Map<OperationType, Map<SObjectType, SObjectAggregatedResult>> operationResultsByObjectType = new Map<OperationType, Map<SObjectType, SObjectAggregatedResult>>();

        private DmlResult() {
            for (OperationType operationType : OperationType.values()) {
                this.operationResultsByObjectType.put(operationType, new Map<SObjectType, SObjectAggregatedResult>());
            }
        }

        private DmlResult add(OperationResult result) {
            OperationType operationType = result.operationType();
            SObjectType objectType = result.objectType();

            SObjectAggregatedResult aggregatedResult = this.operationResultsByObjectType.get(operationType).get(objectType);

            if (aggregatedResult == null) {
                aggregatedResult = new SObjectAggregatedResult(operationType, objectType);
                this.operationResultsByObjectType.get(operationType).put(objectType, aggregatedResult);
            }

            aggregatedResult.add(result);

            return this;
        }

        public List<OperationResult> inserts() {
            return this.getOperationResults(OperationType.INSERT_DML);
        }

        public List<OperationResult> updates() {
            return this.getOperationResults(OperationType.UPDATE_DML);
        }

        public List<OperationResult> upserts() {
            return this.getOperationResults(OperationType.UPSERT_DML);
        }

        public List<OperationResult> deletes() {
            return this.getOperationResults(OperationType.DELETE_DML);
        }

        public List<OperationResult> undeletes() {
            return this.getOperationResults(OperationType.UNDELETE_DML);
        }

        public List<OperationResult> merges() {
            return this.getOperationResults(OperationType.MERGE_DML);
        }

        public List<OperationResult> events() {
            return this.getOperationResults(OperationType.PUBLISH_DML);
        }

        public OperationResult insertsOf(SObjectType objectType) {
            return this.getOperationResult(OperationType.INSERT_DML, objectType);
        }

        public OperationResult updatesOf(SObjectType objectType) {
            return this.getOperationResult(OperationType.UPDATE_DML, objectType);
        }

        public OperationResult upsertsOf(SObjectType objectType) {
            return this.getOperationResult(OperationType.UPSERT_DML, objectType);
        }

        public OperationResult deletesOf(SObjectType objectType) {
            return this.getOperationResult(OperationType.DELETE_DML, objectType);
        }

        public OperationResult undeletesOf(SObjectType objectType) {
            return this.getOperationResult(OperationType.UNDELETE_DML, objectType);
        }

        public OperationResult mergesOf(SObjectType objectType) {
            return this.getOperationResult(OperationType.MERGE_DML, objectType);
        }

        public OperationResult eventsOf(SObjectType objectType) {
            return this.getOperationResult(OperationType.PUBLISH_DML, objectType);
        }

        private List<OperationResult> getOperationResults(OperationType operationType) {
            return this.operationResultsByObjectType.get(operationType).values();
        }

        private OperationResult getOperationResult(OperationType operationType, SObjectType objectType) {
            return this.operationResultsByObjectType.get(operationType).get(objectType) ?? new SObjectAggregatedResult(operationType, objectType);
        }

        public List<OperationResult> all() {
            List<OperationResult> allResults = new List<OperationResult>();

            for (OperationType operationType : this.operationResultsByObjectType.keySet()) {
                allResults.addAll(this.operationResultsByObjectType.get(operationType).values());
            }

            return allResults;
        }

        public Boolean hasFailures() {
            return !this.failures().isEmpty();
        }

        public List<SObject> failures() {
            List<SObject> failures = new List<SObject>();

            for (OperationResult operationResult : this.all()) {
                failures.addAll(operationResult.failures());
            }

            return failures;
        }

        public List<Error> errors() {
            List<Error> errors = new List<Error>();

            for (OperationResult operationResult : this.all()) {
                errors.addAll(operationResult.errors());
            }

            return errors;
        }

        public Integer dmlStatements() {
            Integer dmlStatements = 0;

            for (OperationResult operationResult : this.all()) {
                dmlStatements += operationResult.dmlStatements();
            }

            return dmlStatements;
        }

        public Integer dmlRows() {
            Integer dmlRows = 0;

            for (OperationResult operationResult : this.all()) {
                dmlRows += operationResult.records().size();
            }

            return dmlRows;
        }
    }

    private class Configuration {
        private System.AccessLevel accessMode = System.AccessLevel.USER_MODE;
        private Database.DmlOptions options = new Database.DmlOptions();
        private DmlSharing sharingExecutor = new InheritedSharing();
        private DuplicateCombineStrategy duplicateCombineStrategy = new ThrownExceptionDuplicateStrategy();
        private Boolean allOrNone = true;
        private Boolean includeOperationIdInErrorMessage = false;
        private Integer chunkSize = null;
        private String dmlIdentifier = null;
        private List<DML.OperationType> customOperationOrder = null;

        private Configuration() {
            this.options.optAllOrNone = true;
        }

        private void allowPartialSuccess() {
            this.allOrNone = false;
            this.options.optAllOrNone = false;
        }

        private void options(Database.DmlOptions options) {
            this.options = options;
            this.options.optAllOrNone = this.options.optAllOrNone ?? this.allOrNone ?? true;
            this.allOrNone = this.options.optAllOrNone;
        }

        private void preview() {
            System.debug(
                LoggingLevel.ERROR,
                '\n\n============ DML Configuration ============' +
                    '\nOptions: ' +
                    JSON.serializePretty(this.options) +
                    '\nSharing Executor: ' +
                    String.valueOf(this.sharingExecutor).split(':')[0] +
                    '\nAll Or None: ' +
                    this.allOrNone +
                    '\nChunk Size: ' +
                    this.chunkSize +
                    '\nDML Identifier: ' +
                    this.dmlIdentifier +
                    '\n=======================================\n'
            );
        }
    }

    private abstract inherited sharing class DmlOperation {
        private SObjectType objectType;
        private Configuration globalConfiguration;
        private String bucketKey;
        private final String operationId = UUID.randomUUID().toString();

        protected DmlOperation(SObjectType objectType, Configuration configuration) {
            this.objectType = objectType;
            this.globalConfiguration = configuration;
        }

        private SObjectType getObjectType() {
            return this.objectType;
        }

        private OperationResult commitWork(List<EnhancedRecord> records) {
            return this.globalConfiguration.sharingExecutor.execute(this, records);
        }

        private OperationResult commitWork(Records records) {
            List<EnhancedRecord> enhancedRecords = new List<EnhancedRecord>();

            for (Record record : records.get()) {
                enhancedRecords.add(record.get());
            }

            return this.commitWork(enhancedRecords);
        }

        private OperationResult execute(List<EnhancedRecord> records) {
            this.validate(records);

            List<SObject> recordsToProcess = this.getRecordsToProcess(records);

            if (this.globalConfiguration.chunkSize == null) {
                return this.executeChunk(recordsToProcess);
            }

            SObjectAggregatedResult result = new SObjectAggregatedResult(this.getOperationType(), this.objectType);

            for (List<SObject> chunk : this.splitIntoChunks(recordsToProcess)) {
                result.add(this.executeChunk(chunk));
            }

            return result;
        }

        private OperationResult executeChunk(List<SObject> recordsToProcess) {
            ExecutionResult result = new ExecutionResult(this.getOperationType(), this.objectType, this.operationId)
                .setRecords(recordsToProcess)
                .setDmlStatements(this.getDmlStatementsPerChunk());

            DmlMock dmlMock = mockByDmlIdentifier.get(this.globalConfiguration.dmlIdentifier);

            if (dmlMock != null && dmlMock.shouldBeMocked(this.getOperationType(), this.objectType)) {
                return result.setRecordResults(dmlMock.getMockedRecordResults(this, recordsToProcess));
            }

            try {
                result.setRecordResults(this.getResultAdapter().get(this.executeDml(recordsToProcess), recordsToProcess));
            } catch (Exception e) {
                this.log(result.setException(e).setRecordResults(this.getFailedRecordResults(recordsToProcess, e)));

                if (this.globalConfiguration.includeOperationIdInErrorMessage) {
                    e.setMessage(e.getMessage() + ' | Contact your administrator with Error ID: ' + this.operationId);
                }

                throw e;
            }

            if (result.hasFailures()) {
                this.log(result);
            }

            return result;
        }

        private void log(OperationResult result) {
            dmlLogger?.log(result);
        }

        private List<RecordResult> getFailedRecordResults(List<SObject> recordsToProcess, Exception e) {
            Map<Integer, List<RecordProcessingError>> errorsByRowIndex = this.getRowErrors(e);
            List<RecordResult> failedRecordResults = new List<RecordResult>();

            for (Integer i = 0; i < recordsToProcess.size(); i++) {
                SObject record = recordsToProcess[i];
                DmlRecordResult failedRecord = new DmlRecordResult().isSuccess(false).recordId(record.Id).record(record);

                for (RecordProcessingError rowError : errorsByRowIndex.get(i) ?? new List<RecordProcessingError>()) {
                    failedRecord.error(rowError);
                }

                failedRecordResults.add(failedRecord);
            }

            return failedRecordResults;
        }

        private Map<Integer, List<RecordProcessingError>> getRowErrors(Exception e) {
            Map<Integer, List<RecordProcessingError>> errorsByRowIndex = new Map<Integer, List<RecordProcessingError>>();

            if (!(e instanceof DmlException)) {
                return errorsByRowIndex;
            }

            DmlException dmlException = (DmlException) e;

            for (Integer i = 0; i < dmlException.getNumDml(); i++) {
                Integer rowIndex = dmlException.getDmlIndex(i);

                if (!errorsByRowIndex.containsKey(rowIndex)) {
                    errorsByRowIndex.put(rowIndex, new List<RecordProcessingError>());
                }

                errorsByRowIndex.get(rowIndex)
                    .add(
                        new RecordProcessingError().setMessage(dmlException.getDmlMessage(i)).setStatusCode(dmlException.getDmlType(i)).setFields(dmlException.getDmlFieldNames(i))
                    );
            }

            return errorsByRowIndex;
        }

        private List<SObject> getRecordsToProcess(List<EnhancedRecord> records) {
            List<SObject> recordsToProcess = new List<SObject>();

            for (EnhancedRecord enhancedRecord : records) {
                enhancedRecord.resolveRecordRelationships();
                recordsToProcess.add(enhancedRecord.getRecord());
            }

            return recordsToProcess;
        }

        private List<List<SObject>> splitIntoChunks(List<SObject> recordsToProcess) {
            List<List<SObject>> chunks = new List<List<SObject>>{ new List<SObject>() };

            for (SObject record : recordsToProcess) {
                List<SObject> currentChunk = chunks[chunks.size() - 1];

                if (currentChunk.size() == this.globalConfiguration.chunkSize) {
                    currentChunk = new List<SObject>();
                    chunks.add(currentChunk);
                }

                currentChunk.add(record);
            }

            return chunks;
        }

        protected virtual Integer getDmlStatementsPerChunk() {
            return 1;
        }

        protected abstract OperationType getOperationType();
        protected abstract DmlResultAdapter getResultAdapter();
        protected abstract List<Object> executeDml(List<SObject> recordsToProcess);
        protected abstract DmlRecordResult executeMockedDml(SObject record);

        private void validate(List<EnhancedRecord> records) {
            for (EnhancedRecord enhancedRecord : records) {
                this.validate(enhancedRecord);
            }
        }

        protected virtual void validate(EnhancedRecord enhancedRecord) {
            return;
        }
    }

    // Operations

    private inherited sharing class InsertOperation extends DmlOperation {
        private InsertOperation(SObjectType objectType, Configuration configuration) {
            super(objectType, configuration);
        }

        protected override OperationType getOperationType() {
            return OperationType.INSERT_DML;
        }

        protected override DmlResultAdapter getResultAdapter() {
            return new SaveResultAdapter();
        }

        protected override void validate(EnhancedRecord enhancedRecord) {
            if (enhancedRecord.hasId()) {
                throw new DmlException('Only records without an Id can be registered as new.');
            }
        }

        protected override List<Object> executeDml(List<SObject> recordsToProcess) {
            return Database.insert(recordsToProcess, this.globalConfiguration.options, this.globalConfiguration.accessMode);
        }

        protected override DmlRecordResult executeMockedDml(SObject record) {
            record.put('Id', randomIdGenerator.get(record.getSObjectType()));
            return new DmlRecordResult().isSuccess(true).recordId(record.Id).record(record);
        }
    }

    private inherited sharing class UpsertOperation extends DmlOperation {
        private SObjectField externalIdField;

        private UpsertOperation(SObjectType objectType, Configuration configuration) {
            super(objectType, configuration);
        }

        private UpsertOperation withExternalIdField(SObjectField externalIdField) {
            this.externalIdField = externalIdField;
            return this;
        }

        protected override OperationType getOperationType() {
            return OperationType.UPSERT_DML;
        }

        protected override DmlResultAdapter getResultAdapter() {
            return new UpsertResultAdapter();
        }

        protected override List<Object> executeDml(List<SObject> recordsToProcess) {
            if (this.externalIdField == null) {
                return Database.upsert(recordsToProcess, this.globalConfiguration.allOrNone, this.globalConfiguration.accessMode);
            }

            return Database.upsert(recordsToProcess, this.externalIdField, this.globalConfiguration.allOrNone, this.globalConfiguration.accessMode);
        }

        protected override DmlRecordResult executeMockedDml(SObject record) {
            if (record.Id == null) {
                record.put('Id', randomIdGenerator.get(record.getSObjectType()));
            }
            return new DmlRecordResult().isSuccess(true).recordId(record.Id).record(record);
        }
    }

    private inherited sharing class UpdateOperation extends DmlOperation {
        private UpdateOperation(SObjectType objectType, Configuration configuration) {
            super(objectType, configuration);
        }

        protected override OperationType getOperationType() {
            return OperationType.UPDATE_DML;
        }

        protected override DmlResultAdapter getResultAdapter() {
            return new SaveResultAdapter();
        }

        protected override void validate(EnhancedRecord enhancedRecord) {
            if (!enhancedRecord.hasId()) {
                throw new DmlException('Only existing records can be updated.');
            }
        }

        protected override List<Object> executeDml(List<SObject> recordsToProcess) {
            return Database.update(recordsToProcess, this.globalConfiguration.options, this.globalConfiguration.accessMode);
        }

        protected override DmlRecordResult executeMockedDml(SObject record) {
            return new DmlRecordResult().isSuccess(true).recordId(record.Id).record(record);
        }
    }

    private inherited sharing class MergeOperation extends DmlOperation {
        private EnhancedRecord mergeToRecord;

        private MergeOperation(SObjectType objectType, Configuration configuration, Record mergeToRecord) {
            super(objectType, configuration);
            this.validate(mergeToRecord.get());
            this.mergeToRecord = mergeToRecord.get();
        }

        protected override OperationType getOperationType() {
            return OperationType.MERGE_DML;
        }

        protected override DmlResultAdapter getResultAdapter() {
            return new MergeResultAdapter();
        }

        protected override void validate(EnhancedRecord enhancedRecord) {
            if (!enhancedRecord.hasId()) {
                throw new DmlException('Only existing records can be merged.');
            }
        }

        protected override List<Object> executeDml(List<SObject> recordsToProcess) {
            return Database.merge(this.mergeToRecord.getRecord(), recordsToProcess, this.globalConfiguration.allOrNone, this.globalConfiguration.accessMode);
        }

        protected override DmlRecordResult executeMockedDml(SObject record) {
            return new DmlRecordResult().isSuccess(true).recordId(record.Id).record(record);
        }
    }

    private inherited sharing class DeleteOperation extends DmlOperation {
        private Boolean isHardDelete = false;

        private DeleteOperation(SObjectType objectType, Configuration configuration) {
            super(objectType, configuration);
        }

        private DeleteOperation withHardDelete() {
            this.isHardDelete = true;
            return this;
        }

        protected override Integer getDmlStatementsPerChunk() {
            return this.isHardDelete ? 2 : 1; // Database.emptyRecycleBin is a second DML statement
        }

        protected override OperationType getOperationType() {
            return OperationType.DELETE_DML;
        }

        protected override DmlResultAdapter getResultAdapter() {
            return new DeleteResultAdapter();
        }

        protected override void validate(EnhancedRecord enhancedRecord) {
            if (!enhancedRecord.hasId()) {
                throw new DmlException('Only existing records can be registered as deleted.');
            }
        }

        protected override List<Object> executeDml(List<SObject> recordsToProcess) {
            List<Object> dmlResults = Database.delete(recordsToProcess, this.globalConfiguration.allOrNone, this.globalConfiguration.accessMode);

            if (this.isHardDelete) {
                Database.emptyRecycleBin(recordsToProcess);
            }

            return dmlResults;
        }

        protected override DmlRecordResult executeMockedDml(SObject record) {
            return new DmlRecordResult().isSuccess(true).recordId(record.Id).record(record);
        }
    }

    private inherited sharing class UndeleteOperation extends DmlOperation {
        private UndeleteOperation(SObjectType objectType, Configuration configuration) {
            super(objectType, configuration);
        }

        protected override OperationType getOperationType() {
            return OperationType.UNDELETE_DML;
        }

        protected override DmlResultAdapter getResultAdapter() {
            return new UndeleteResultAdapter();
        }

        protected override void validate(EnhancedRecord enhancedRecord) {
            if (!enhancedRecord.hasId()) {
                throw new DmlException('Only deleted records can be undeleted.');
            }
        }

        protected override List<Object> executeDml(List<SObject> recordsToProcess) {
            return Database.undelete(recordsToProcess, this.globalConfiguration.allOrNone, this.globalConfiguration.accessMode);
        }

        protected override DmlRecordResult executeMockedDml(SObject record) {
            return new DmlRecordResult().isSuccess(true).recordId(record.Id).record(record);
        }
    }

    private inherited sharing class PlatformEventOperation extends DmlOperation {
        private PlatformEventOperation(SObjectType objectType, Configuration configuration) {
            super(objectType, configuration);
        }

        protected override OperationType getOperationType() {
            return OperationType.PUBLISH_DML;
        }

        protected override DmlResultAdapter getResultAdapter() {
            return new SaveResultAdapter();
        }

        protected override List<Object> executeDml(List<SObject> recordsToProcess) {
            return EventBus.publishWithAccessLevel(recordsToProcess, this.globalConfiguration.accessMode);
        }

        protected override DmlRecordResult executeMockedDml(SObject record) {
            return new DmlRecordResult().isSuccess(true).recordId(randomIdGenerator.get(record.getSObjectType())).record(record);
        }
    }

    // Sharing Executors

    private interface DmlSharing {
        OperationResult execute(DmlOperation operation, List<EnhancedRecord> records);
    }

    private inherited sharing class InheritedSharing implements DmlSharing {
        public OperationResult execute(DmlOperation operation, List<EnhancedRecord> records) {
            return operation.execute(records);
        }
    }

    private without sharing class WithoutSharing implements DmlSharing {
        public OperationResult execute(DmlOperation operation, List<EnhancedRecord> records) {
            return operation.execute(records);
        }
    }

    private with sharing class WithSharing implements DmlSharing {
        public OperationResult execute(DmlOperation operation, List<EnhancedRecord> records) {
            return operation.execute(records);
        }
    }

    // Result Adapters

    private abstract class DmlResultAdapter {
        public List<RecordResult> get(List<Object> dmlResults, List<SObject> processedRecords) {
            List<RecordResult> recordResults = new List<RecordResult>();

            for (Integer i = 0; i < dmlResults.size(); i++) {
                recordResults.add(this.transform(dmlResults[i]).record(processedRecords[i]));
            }

            return recordResults;
        }

        protected abstract DmlRecordResult transform(Object result);
    }

    private class SaveResultAdapter extends DmlResultAdapter {
        public override DmlRecordResult transform(Object result) {
            Database.SaveResult saveResult = (Database.SaveResult) result;

            return new DmlRecordResult().isSuccess(saveResult.isSuccess()).recordId(saveResult.getId()).errors(saveResult.getErrors());
        }
    }

    private class UpsertResultAdapter extends DmlResultAdapter {
        public override DmlRecordResult transform(Object result) {
            Database.UpsertResult upsertResult = (Database.UpsertResult) result;

            return new DmlRecordResult().isSuccess(upsertResult.isSuccess()).recordId(upsertResult.getId()).errors(upsertResult.getErrors());
        }
    }

    private class MergeResultAdapter extends DmlResultAdapter {
        public override DmlRecordResult transform(Object result) {
            Database.MergeResult mergeResult = (Database.MergeResult) result;

            return new DmlRecordResult().isSuccess(mergeResult.isSuccess()).recordId(mergeResult.getId()).errors(mergeResult.getErrors());
        }
    }

    private class DeleteResultAdapter extends DmlResultAdapter {
        public override DmlRecordResult transform(Object result) {
            Database.DeleteResult deleteResult = (Database.DeleteResult) result;

            return new DmlRecordResult().isSuccess(deleteResult.isSuccess()).recordId(deleteResult.getId()).errors(deleteResult.getErrors());
        }
    }

    private class UndeleteResultAdapter extends DmlResultAdapter {
        public override DmlRecordResult transform(Object result) {
            Database.UndeleteResult undeleteResult = (Database.UndeleteResult) result;

            return new DmlRecordResult().isSuccess(undeleteResult.isSuccess()).recordId(undeleteResult.getId()).errors(undeleteResult.getErrors());
        }
    }

    private interface DuplicateCombineStrategy {
        void combine(EnhancedRecord mergeToRecord, EnhancedRecord duplicateRecord);
    }

    private class ThrownExceptionDuplicateStrategy implements DuplicateCombineStrategy {
        public void combine(EnhancedRecord mergeToRecord, EnhancedRecord duplicateRecord) {
            throw new DmlException('Duplicate records found during registration. Fix the code or use the combineOnDuplicate() method.');
        }
    }

    private class MergeDuplicateStrategy implements DuplicateCombineStrategy {
        public void combine(EnhancedRecord mergeToRecord, EnhancedRecord duplicateRecord) {
            SObject existingRecord = mergeToRecord.getRecord();
            SObject duplicateSObject = duplicateRecord.getRecord();

            // SObject.get(field) is about 6 times slower than reading the value from the populated fields map
            Map<String, Object> duplicateRecordValueByPopulatedField = duplicateSObject.getPopulatedFieldsAsMap();

            for (String field : duplicateRecordValueByPopulatedField.keySet()) {
                existingRecord.put(field, duplicateRecordValueByPopulatedField.get(field));
            }

            for (ParentRelationship parentRelationship : duplicateRecord.parentRelationships) {
                mergeToRecord.withRelationship(parentRelationship);
            }

            for (ExternalRelationship externalRelationship : duplicateRecord.externalRelationships) {
                mergeToRecord.withRelationship(externalRelationship);
            }
        }
    }

    private abstract class DmlOperationResult implements OperationResult {
        private OperationType type;
        private SObjectType objectType;
        private List<RecordResult> recordResults = new List<RecordResult>();
        private List<SObject> records = new List<SObject>();
        private List<SObject> successes = new List<SObject>();
        private List<SObject> failures = new List<SObject>();
        private List<Error> errors = new List<Error>();
        private Exception dmlException;
        private String operationId;
        private Integer dmlStatements = 0;

        private DmlOperationResult(OperationType type, SObjectType objectType) {
            this.type = type;
            this.objectType = objectType;
        }

        public SObjectType objectType() {
            return this.objectType;
        }

        public String operationId() {
            return this.operationId;
        }

        public OperationType operationType() {
            return this.type;
        }

        public Boolean hasFailures() {
            return !this.failures().isEmpty();
        }

        public Exception exception() {
            return this.dmlException;
        }

        public List<Error> errors() {
            return this.errors;
        }

        public List<SObject> records() {
            return this.records;
        }

        public List<SObject> successes() {
            return this.successes;
        }

        public List<SObject> failures() {
            return this.failures;
        }

        public List<RecordResult> recordResults() {
            return this.recordResults;
        }

        public Integer dmlStatements() {
            return this.dmlStatements;
        }

        private void addRecordResults(List<RecordResult> recordResults) {
            this.recordResults.addAll(recordResults);

            for (RecordResult recordResult : recordResults) {
                if (recordResult.isSuccess()) {
                    this.successes.add(recordResult.record());
                    continue;
                }

                this.errors.addAll(recordResult.errors());
                this.failures.add(recordResult.record());
            }
        }
    }

    private class ExecutionResult extends DmlOperationResult {
        private ExecutionResult(OperationType type, SObjectType objectType, String operationId) {
            super(type, objectType);
            this.operationId = operationId;
        }

        private ExecutionResult setRecords(List<SObject> records) {
            this.records = records;
            return this;
        }

        private ExecutionResult setRecordResults(List<RecordResult> recordResults) {
            this.addRecordResults(recordResults);
            return this;
        }

        private ExecutionResult setDmlStatements(Integer dmlStatements) {
            this.dmlStatements = dmlStatements;
            return this;
        }

        private ExecutionResult setException(Exception dmlException) {
            this.dmlException = dmlException;
            return this;
        }
    }

    private class SObjectAggregatedResult extends DmlOperationResult {
        private SObjectAggregatedResult(OperationType type, SObjectType objectType) {
            super(type, objectType);
        }

        private SObjectAggregatedResult add(OperationResult recordResult) {
            this.addRecordResults(recordResult.recordResults());
            this.records.addAll(recordResult.records());
            this.operationId = this.operationId ?? recordResult.operationId();
            this.dmlStatements += recordResult.dmlStatements();
            return this;
        }
    }

    private class DmlRecordResult implements RecordResult {
        private Id recordId;
        private SObject record;
        private Boolean isSuccess = false;
        private List<Error> errors = new List<Error>();

        public Id id() {
            return this.recordId;
        }

        public SObject record() {
            return this.record;
        }

        public Boolean isSuccess() {
            return this.isSuccess;
        }

        public List<Error> errors() {
            return this.errors;
        }

        private DmlRecordResult recordId(Id recordId) {
            this.recordId = recordId;
            return this;
        }

        private DmlRecordResult record(SObject record) {
            this.record = record;
            return this;
        }

        @SuppressWarnings('PMD.AvoidBooleanMethodParameters')
        private DmlRecordResult isSuccess(Boolean isSuccess) {
            this.isSuccess = isSuccess;
            return this;
        }

        private DmlRecordResult error(Error error) {
            this.errors.add(error);
            return this;
        }

        private DmlRecordResult errors(List<Database.Error> errors) {
            for (Database.Error error : errors ?? new List<Database.Error>()) {
                this.errors.add(new RecordProcessingError(error));
            }
            return this;
        }
    }

    private class RecordProcessingError implements Error {
        private String message;
        private System.StatusCode statusCode;
        private List<String> fields;

        private RecordProcessingError() {
            // Default constructor for builder pattern
        }

        private RecordProcessingError(Database.Error error) {
            this.message = error.getMessage();
            this.statusCode = error.getStatusCode();
            this.fields = error.getFields();
        }

        private RecordProcessingError setMessage(String message) {
            this.message = message;
            return this;
        }

        private RecordProcessingError setStatusCode(System.StatusCode statusCode) {
            this.statusCode = statusCode;
            return this;
        }

        private RecordProcessingError setFields(List<String> fields) {
            this.fields = fields;
            return this;
        }

        public String message() {
            return this.message;
        }

        public System.StatusCode statusCode() {
            return this.statusCode;
        }

        public List<String> fields() {
            return this.fields;
        }
    }

    private class DmlMock implements Mockable {
        private Set<OperationType> mockedOperationTypes = new Set<OperationType>();
        private Set<OperationType> exceptionOperationTypes = new Set<OperationType>();

        private Map<OperationType, Set<SObjectType>> mockedObjectTypesByOperationType = new Map<OperationType, Set<SObjectType>>();
        private Map<OperationType, Set<SObjectType>> exceptionObjectTypesByOperationType = new Map<OperationType, Set<SObjectType>>();

        public Mockable allDmls() {
            this.mockedOperationTypes.addAll(OperationType.values());
            return this;
        }

        public Mockable allInserts() {
            return this.thenMockDml(OperationType.INSERT_DML);
        }

        public Mockable allUpdates() {
            return this.thenMockDml(OperationType.UPDATE_DML);
        }

        public Mockable allUpserts() {
            return this.thenMockDml(OperationType.UPSERT_DML);
        }

        public Mockable allDeletes() {
            return this.thenMockDml(OperationType.DELETE_DML);
        }

        public Mockable allUndeletes() {
            return this.thenMockDml(OperationType.UNDELETE_DML);
        }

        public Mockable allMerges() {
            return this.thenMockDml(OperationType.MERGE_DML);
        }

        public Mockable allPublishes() {
            return this.thenMockDml(OperationType.PUBLISH_DML);
        }

        private Mockable thenMockDml(OperationType dmlType) {
            this.mockedOperationTypes.add(dmlType);
            return this;
        }

        public Mockable insertsFor(SObjectType objectType) {
            return this.thenMockDmlFor(OperationType.INSERT_DML, objectType);
        }

        public Mockable updatesFor(SObjectType objectType) {
            return this.thenMockDmlFor(OperationType.UPDATE_DML, objectType);
        }

        public Mockable upsertsFor(SObjectType objectType) {
            return this.thenMockDmlFor(OperationType.UPSERT_DML, objectType);
        }

        public Mockable deletesFor(SObjectType objectType) {
            return this.thenMockDmlFor(OperationType.DELETE_DML, objectType);
        }

        public Mockable undeletesFor(SObjectType objectType) {
            return this.thenMockDmlFor(OperationType.UNDELETE_DML, objectType);
        }

        public Mockable mergesFor(SObjectType objectType) {
            return this.thenMockDmlFor(OperationType.MERGE_DML, objectType);
        }

        public Mockable publishesFor(SObjectType objectType) {
            return this.thenMockDmlFor(OperationType.PUBLISH_DML, objectType);
        }

        private Mockable thenMockDmlFor(OperationType dmlType, SObjectType objectType) {
            if (!this.mockedObjectTypesByOperationType.containsKey(dmlType)) {
                this.mockedObjectTypesByOperationType.put(dmlType, new Set<SObjectType>());
            }
            this.mockedObjectTypesByOperationType.get(dmlType).add(objectType);
            return this;
        }

        public Mockable exceptionOnInserts() {
            return this.thenExceptionOn(OperationType.INSERT_DML);
        }

        public Mockable exceptionOnUpdates() {
            return this.thenExceptionOn(OperationType.UPDATE_DML);
        }

        public Mockable exceptionOnUpserts() {
            return this.thenExceptionOn(OperationType.UPSERT_DML);
        }

        public Mockable exceptionOnDeletes() {
            return this.thenExceptionOn(OperationType.DELETE_DML);
        }

        public Mockable exceptionOnUndeletes() {
            return this.thenExceptionOn(OperationType.UNDELETE_DML);
        }

        public Mockable exceptionOnMerges() {
            return this.thenExceptionOn(OperationType.MERGE_DML);
        }

        public Mockable exceptionOnPublishes() {
            return this.thenExceptionOn(OperationType.PUBLISH_DML);
        }

        private Mockable thenExceptionOn(OperationType dmlType) {
            this.exceptionOperationTypes.add(dmlType);
            return this;
        }

        public Mockable exceptionOnInsertsFor(SObjectType objectType) {
            return this.thenExceptionOnFor(OperationType.INSERT_DML, objectType);
        }

        public Mockable exceptionOnUpdatesFor(SObjectType objectType) {
            return this.thenExceptionOnFor(OperationType.UPDATE_DML, objectType);
        }

        public Mockable exceptionOnUpsertsFor(SObjectType objectType) {
            return this.thenExceptionOnFor(OperationType.UPSERT_DML, objectType);
        }

        public Mockable exceptionOnDeletesFor(SObjectType objectType) {
            return this.thenExceptionOnFor(OperationType.DELETE_DML, objectType);
        }

        public Mockable exceptionOnUndeletesFor(SObjectType objectType) {
            return this.thenExceptionOnFor(OperationType.UNDELETE_DML, objectType);
        }

        public Mockable exceptionOnMergesFor(SObjectType objectType) {
            return this.thenExceptionOnFor(OperationType.MERGE_DML, objectType);
        }

        public Mockable exceptionOnPublishesFor(SObjectType objectType) {
            return this.thenExceptionOnFor(OperationType.PUBLISH_DML, objectType);
        }

        private Mockable thenExceptionOnFor(OperationType dmlType, SObjectType objectType) {
            if (!this.exceptionObjectTypesByOperationType.containsKey(dmlType)) {
                this.exceptionObjectTypesByOperationType.put(dmlType, new Set<SObjectType>());
            }
            this.exceptionObjectTypesByOperationType.get(dmlType).add(objectType);
            return this;
        }

        private Boolean shouldBeMocked(OperationType dmlType, SObjectType objectType) {
            return this.mockedOperationTypes.contains(dmlType) ||
                (this.mockedObjectTypesByOperationType.get(dmlType) ?? new Set<SObjectType>()).contains(objectType) ||
                this.shouldThrowException(dmlType, objectType);
        }

        private List<RecordResult> getMockedRecordResults(DmlOperation operation, List<SObject> recordsToProcess) {
            if (this.shouldThrowException(operation.getOperationType(), operation.getObjectType())) {
                if (operation.globalConfiguration.allOrNone) {
                    throw new DmlException('Exception thrown for ' + operation.getOperationType() + ' operation.');
                }

                // all or none is false, so we need to return a list of record results with errors
                return this.getMockedRecordErrors(operation, recordsToProcess);
            }

            return this.getMockedRecordSuccesses(operation, recordsToProcess);
        }

        private List<RecordResult> getMockedRecordErrors(DmlOperation operation, List<SObject> recordsToProcess) {
            List<RecordResult> recordResults = new List<RecordResult>();
            String errorMessage = 'Exception thrown for ' + operation.getOperationType() + ' operation.';

            for (SObject record : recordsToProcess) {
                DmlRecordResult recordResult = new DmlRecordResult()
                    .isSuccess(false)
                    .error(new RecordProcessingError().setMessage(errorMessage).setStatusCode(System.StatusCode.ALREADY_IN_PROCESS).setFields(new List<String>{ 'Id' }))
                    .record(record);

                recordResults.add(recordResult);
            }

            return recordResults;
        }

        private List<RecordResult> getMockedRecordSuccesses(DmlOperation operation, List<SObject> recordsToProcess) {
            List<RecordResult> recordResults = new List<RecordResult>();

            for (SObject record : recordsToProcess) {
                recordResults.add(operation.executeMockedDml(record));
            }

            return recordResults;
        }

        private Boolean shouldThrowException(OperationType dmlType, SObjectType objectType) {
            return this.exceptionOperationTypes.contains(dmlType) || (this.exceptionObjectTypesByOperationType.get(dmlType) ?? new Set<SObjectType>()).contains(objectType);
        }
    }

    private class DmlRecords implements Records {
        private List<Record> records = new List<Record>();
        private SObjectType objectType;

        private Map<SObjectField, Object> valueByField = new Map<SObjectField, Object>();
        private List<ParentRelationship> parentRelationships = new List<ParentRelationship>();
        private List<ExternalRelationship> externalRelationships = new List<ExternalRelationship>();

        private DmlRecords(List<SObject> records) {
            if (records == null) {
                throw new DmlException('Invalid argument: records. Records cannot be null.');
            }

            this.objectType = this.resolveObjectType(records);

            for (SObject record : records) {
                this.records.add(new DmlRecord(record));
            }
        }

        private SObjectType resolveObjectType(List<SObject> records) {
            if (records == null) {
                return null;
            }

            SObjectType resolvedType = null;

            for (SObject record : records) {
                if (record == null) {
                    continue;
                }

                SObjectType currentType = record.getSObjectType();
                if (resolvedType == null) {
                    resolvedType = currentType;
                    continue;
                }

                if (resolvedType != currentType) {
                    throw new DmlException('Mixed SObject types in a single List<SObject> operation are not supported.');
                }
            }

            return resolvedType;
        }

        private DmlRecords(Iterable<Id> recordIds) {
            this.setObjectTypeBasedOnIds(recordIds);

            for (Id recordId : recordIds) {
                this.records.add(new DmlRecord(recordId));
            }
        }

        private void setObjectTypeBasedOnIds(Iterable<Id> recordIds) {
            Iterator<Id> it = recordIds.iterator();
            if (it.hasNext()) {
                this.objectType = it.next().getSObjectType();
            }
        }

        public DmlRecords with(SObjectField field, Object value) {
            this.valueByField.put(field, value);
            return this;
        }

        public DmlRecords withRelationship(SObjectField relationshipField, SObject relatedToRecord) {
            this.parentRelationships.add(new ParentRelationship(relationshipField, new EnhancedRecord(relatedToRecord)));
            return this;
        }

        public DmlRecords withRelationship(SObjectField relationshipField, SObjectField externalIdField, Object externalId) {
            this.externalRelationships.add(new ExternalRelationship(relationshipField, externalIdField, externalId));
            return this;
        }

        public List<Record> get() {
            if (this.hasNothingToPopulate()) {
                return this.records;
            }

            for (Record record : this.records) {
                EnhancedRecord enhancedRecord = record.get();

                this.populateFieldsValues(enhancedRecord);
                this.populateParentRelationships(enhancedRecord);
                this.populateExternalRelationships(enhancedRecord);
            }

            return this.records;
        }

        public SObjectType getSObjectType() {
            return this.objectType;
        }

        private Boolean hasNothingToPopulate() {
            return this.valueByField.isEmpty() && this.parentRelationships.isEmpty() && this.externalRelationships.isEmpty();
        }

        private void populateFieldsValues(EnhancedRecord enhancedRecord) {
            for (SObjectField field : this.valueByField.keySet()) {
                enhancedRecord.with(field, this.valueByField.get(field));
            }
        }

        private void populateParentRelationships(EnhancedRecord enhancedRecord) {
            for (ParentRelationship parentRelationship : this.parentRelationships) {
                enhancedRecord.withRelationship(parentRelationship);
            }
        }

        private void populateExternalRelationships(EnhancedRecord enhancedRecord) {
            for (ExternalRelationship externalRelationship : this.externalRelationships) {
                enhancedRecord.withRelationship(externalRelationship);
            }
        }
    }

    private class DmlRecord implements Record {
        private EnhancedRecord enhancedRecord;

        private DmlRecord(SObject record) {
            this.enhancedRecord = new EnhancedRecord(record);
        }

        private DmlRecord(Id recordId) {
            if (recordId == null) {
                throw new DmlException('Invalid argument: recordId. Record ID cannot be null.');
            }

            this.enhancedRecord = new EnhancedRecord(recordId);
        }

        public DmlRecord with(SObjectField field, Object value) {
            this.enhancedRecord.with(field, value);
            return this;
        }

        public DmlRecord withRelationship(SObjectField relationshipField, SObject relatedToRecord) {
            this.withRelationship(relationshipField, new EnhancedRecord(relatedToRecord));
            return this;
        }

        public DmlRecord withRelationship(SObjectField relationshipField, EnhancedRecord enhancedRelatedToRecord) {
            this.enhancedRecord.withRelationship(new ParentRelationship(relationshipField, enhancedRelatedToRecord));
            return this;
        }

        public DmlRecord withRelationship(SObjectField relationshipField, SObjectField externalIdField, Object externalId) {
            this.enhancedRecord.withRelationship(new ExternalRelationship(relationshipField, externalIdField, externalId));
            return this;
        }

        public EnhancedRecord get() {
            return this.enhancedRecord;
        }

        public SObjectType getSObjectType() {
            return this.enhancedRecord.getSObjectType();
        }
    }

    @NamespaceAccessible
    public class EnhancedRecord {
        private SObject currentRecord;
        private DmlOperation operation;
        private Boolean hasTemporaryId = false;

        private List<ParentRelationship> parentRelationships = new List<ParentRelationship>();
        private List<ExternalRelationship> externalRelationships = new List<ExternalRelationship>();

        private EnhancedRecord(SObject currentRecord) {
            this.currentRecord = currentRecord;
        }

        private EnhancedRecord(Id currentRecordId) {
            this(currentRecordId?.getSObjectType()?.newSObject(currentRecordId));
        }

        private void with(SObjectField field, Object value) {
            this.currentRecord.put(field, value);
        }

        private void withRelationship(ParentRelationship parentRelationship) {
            this.parentRelationships.add(parentRelationship);
        }

        private void withRelationship(ExternalRelationship externalRelationship) {
            this.externalRelationships.add(externalRelationship);
        }

        private void setOperation(DmlOperation operation) {
            this.operation = operation;
        }

        private void addToDependencyGraph(OrderDependencyGraph orderDependencyGraph) {
            orderDependencyGraph.ensureRecordIsTracked(this);

            for (ParentRelationship parentRelationship : this.parentRelationships) {
                orderDependencyGraph.addDependency(parentRelationship.getRelatedToEnhancedRecord(), this);
            }
        }

        private void resolveRecordRelationships() {
            for (ParentRelationship parentRelationship : this.parentRelationships) {
                parentRelationship.resolve(this.currentRecord);
            }

            for (ExternalRelationship externalRelationship : this.externalRelationships) {
                externalRelationship.resolve(this.currentRecord);
            }
        }

        private void setTemporaryId() {
            if (this.hasId()) {
                return;
            }

            this.hasTemporaryId = true;
            this.currentRecord.Id = randomIdGenerator.get(this.getSObjectType());
        }

        private void clearTemporaryId() {
            if (!this.hasTemporaryId) {
                return;
            }

            this.hasTemporaryId = false;
            this.currentRecord.Id = null;
        }

        private SObjectType getSObjectType() {
            return this.currentRecord?.getSObjectType();
        }

        private SObject getRecord() {
            return this.currentRecord;
        }

        private Boolean hasId() {
            return String.isNotBlank(this.getRecordId());
        }

        private Id getRecordId() {
            return this.currentRecord?.Id;
        }
    }

    private class ParentRelationship {
        private SObjectField relationshipField;
        private EnhancedRecord relatedToEnhancedRecord;

        private ParentRelationship(SObjectField relationshipField, EnhancedRecord relatedToRecord) {
            this.validateRelationshipField(relationshipField);

            this.relationshipField = relationshipField;
            this.relatedToEnhancedRecord = relatedToRecord;
        }

        private EnhancedRecord getRelatedToEnhancedRecord() {
            return this.relatedToEnhancedRecord;
        }

        private void resolve(SObject currentRecord) {
            if (this.relatedToEnhancedRecord.getRecordId() == null) {
                return;
            }

            currentRecord.put(this.relationshipField, this.relatedToEnhancedRecord.getRecordId());
        }

        private void validateRelationshipField(SObjectField relationshipField) {
            if (String.isBlank(relationshipField.getDescribe().getRelationshipName())) {
                throw new DmlException('Invalid argument: ' + relationshipField.toString() + '. Field supplied is not a relationship field.');
            }
        }
    }

    private class ExternalRelationship {
        private SObjectField relationshipField;
        private SObjectField externalIdField;
        private SObjectType relatedToType;
        private Object relatedRecordExternalId;

        private ExternalRelationship(SObjectField relationshipField, SObjectField relatedObjectExternalIdField, Object relatedRecordExternalId) {
            this.validateRelatedToField(relationshipField);
            this.validateExternalIdField(relationshipField, relatedObjectExternalIdField);

            this.relationshipField = relationshipField;
            this.relatedToType = relationshipField.getDescribe().getReferenceTo()[0];
            this.externalIdField = relatedObjectExternalIdField;
            this.relatedRecordExternalId = relatedRecordExternalId;
        }

        private void resolve(SObject currentRecord) {
            SObject relationshipObject = this.relatedToType.newSObject();
            relationshipObject.put(this.externalIdField.getDescribe().getName(), this.relatedRecordExternalId);

            currentRecord.putSObject(this.relationshipField.getDescribe().getRelationshipName(), relationshipObject);
        }

        private void validateRelatedToField(SObjectField relationshipField) {
            if (String.isBlank(relationshipField.getDescribe().getRelationshipName())) {
                throw new DmlException('Invalid argument: relationshipField. Field supplied is not a relationship field.');
            }
        }

        private void validateExternalIdField(SObjectField relationshipField, SObjectField externalIdField) {
            if (!externalIdField.getDescribe().isExternalId()) {
                throw new DmlException('Invalid argument: externalIdField. Field supplied is not marked as an External Identifier.');
            }

            SObjectType relatedObjectType = relationshipField.getDescribe().getReferenceTo()[0];
            String externalIdFieldName = externalIdField.getDescribe().getName();

            Boolean relatedHasExternalIdField = relatedObjectType.getDescribe().fields.getMap().keySet().contains(externalIdFieldName.toLowerCase());

            if (!relatedHasExternalIdField) {
                throw new DmlException('Invalid argument: externalIdField. Field supplied is not a known field on the target sObject.');
            }
        }
    }

    // Kahn's algorithm for topological sorting of records based on their dependencies
    private class OrderDependencyGraph {
        private Map<Id, Set<Id>> dependentRecordsById = new Map<Id, Set<Id>>();
        private Map<Id, Integer> prerequisiteCountById = new Map<Id, Integer>();

        private void ensureRecordIsTracked(EnhancedRecord enhancedRecord) {
            Id recordId = enhancedRecord.getRecordId();

            if (!this.dependentRecordsById.containsKey(recordId)) {
                this.dependentRecordsById.put(recordId, new Set<Id>());
            }

            if (!this.prerequisiteCountById.containsKey(recordId)) {
                this.prerequisiteCountById.put(recordId, 0);
            }
        }

        private void addDependency(EnhancedRecord prerequisite, EnhancedRecord dependent) {
            if (prerequisite.getRecordId() == dependent.getRecordId()) {
                throw new DmlException('Self-dependency detected for record: ' + prerequisite.getRecordId());
            }

            if (prerequisite.getRecordId() == null) {
                throw new DmlException('Related record has no Id and is not registered in the unit of work.');
            }

            this.ensureRecordIsTracked(prerequisite);
            this.ensureRecordIsTracked(dependent);

            Id prerequisiteId = prerequisite.getRecordId();
            Id dependentId = dependent.getRecordId();

            if (this.dependentRecordsById.get(prerequisiteId).add(dependentId)) {
                this.prerequisiteCountById.put(dependentId, this.prerequisiteCountById.get(dependentId) + 1);
            }
        }

        private List<List<Id>> computeExecutionWaves() {
            if (this.prerequisiteCountById.isEmpty()) {
                return new List<List<Id>>();
            }

            Integer processedCount = 0;
            List<Id> readyToProcessIds = this.findRecordsReadyToProcess();

            List<List<Id>> executionWaves = new List<List<Id>>();

            while (!readyToProcessIds.isEmpty()) {
                List<Id> currentWave = readyToProcessIds;
                executionWaves.add(currentWave);

                List<Id> nextWave = new List<Id>();

                for (Id processedId : currentWave) {
                    processedCount++;

                    for (Id dependentId : (this.dependentRecordsById.get(processedId) ?? new Set<Id>())) {
                        Integer remainingPrerequisites = this.prerequisiteCountById.get(dependentId) - 1;
                        this.prerequisiteCountById.put(dependentId, remainingPrerequisites);

                        if (remainingPrerequisites == 0) {
                            nextWave.add(dependentId);
                        }
                    }
                }

                readyToProcessIds = nextWave;
            }

            if (processedCount != this.prerequisiteCountById.size()) {
                throw new DmlException('Cyclic dependencies detected among records.');
            }

            return executionWaves;
        }

        private List<Id> findRecordsReadyToProcess() {
            List<Id> readyToProcess = new List<Id>();

            for (Id recordId : this.prerequisiteCountById.keySet()) {
                if (this.prerequisiteCountById.get(recordId) == 0) {
                    readyToProcess.add(recordId);
                }
            }

            return readyToProcess;
        }
    }

    @TestVisible
    private class RandomIdGenerator {
        private Integer counter = 0;
        private Map<SObjectType, String> prefixBySObjectType = new Map<SObjectType, String>();

        public Id get(SObjectType objectType) {
            return this.get(this.getPrefix(objectType));
        }

        private Id get(String prefix) {
            this.counter++;
            return Id.valueOf(prefix + '0'.repeat(15 - prefix.length() - String.valueOf(this.counter).length()) + String.valueOf(this.counter));
        }

        private String getPrefix(SObjectType objectType) {
            String prefix = this.prefixBySObjectType.get(objectType);

            if (prefix == null) {
                prefix = objectType.getDescribe().getKeyPrefix();
                this.prefixBySObjectType.put(objectType, prefix);
            }

            return prefix;
        }
    }
}
