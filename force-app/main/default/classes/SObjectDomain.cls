/**********************************************************************
* (c) Copyright 2023 Avenoir Technologies Pvt. Ltd. All rights reserved.
* Ticket Number : US2.1
--------------------------------------------------------------------------------
* Purpose/Methods : This class Will Return create junction object And Sobject records
* Test Class : TagAwayCoreUIControllerTest.cls
--------------------------------------------------------------------------------
* Version History:
* VERSION     DEVELOPER NAME      DATE       DETAIL FEATURES
* 1.0         Chandgiram Baghel   27/04/2023   Initial Development
* 2.0         Pooja Ahuja         12/05/2023   Added tagging action methods
**********************************************************************/

public class SObjectDomain {

    /*Purpose/Methods: This Method will return Map of Id and display field
      @Param : Id tagSettingRecordId and recordId Param Will use to get Id and displayfield.
      @return : Map<String,String>
    */
    public static Map<String,String> getTaggableRecord(Id tagSettingRecordId, Id recordId) {
        String objectName = recordId.getSObjectType().getDescribe().getName();
        Map<String,String> taggableRecord = new Map<String,String>();
        NBC_TagAway__Tag_Setting__c tagSetting =
            TagSettingDomain.getTagSettingData(tagSettingRecordId);
        String catalogObjectName = (String)tagSetting.NBC_TagAway__Catalog_Object__c;
        String targetObjectName = (String)tagSetting.NBC_TagAway__Target_Object__c;
        String filterCatalog = tagSetting.NBC_TagAway__Catalog_Filter_Logic__c;
        String filterTarget  = tagSetting.NBC_TagAway__Target_Filter_Logic__c;
        if (objectName != catalogObjectName) {
            String fieldName = tagSetting.NBC_TagAway__Catalog_Display_Field__c;
            if (fieldName != 'Id') {
                String query = (filterCatalog != null) ? 
                    'SELECT Id, ' + fieldName + ' FROM ' + catalogObjectName + ' ' + filterCatalog :
                    'SELECT Id, ' + fieldName + ' FROM ' + catalogObjectName;
                List<sObject> records = Database.query(query);
                for (sObject record : records) {
                    taggableRecord.put((String)record.get('Id'), (String)record.get(fieldName));
                }
            }
            else {
                String query = (filterCatalog != null) ? 
                    'SELECT Id FROM ' + catalogObjectName + ' ' + filterCatalog :
                    'SELECT Id FROM ' + catalogObjectName;
                List<sObject> records = Database.query(query);
                for (sObject record : records) {
                    taggableRecord.put((String)record.get('Id'), (String)record.get('Id'));
                }
            }
        } 
        else if (objectName != targetObjectName) {
            String fieldName = tagSetting.NBC_TagAway__Target_Display_Field__c;
            if (fieldName != 'Id') {
                String query = (filterTarget != null) ?
                    'SELECT Id, ' + fieldName + ' FROM ' + targetObjectName + ' ' + filterTarget :
                    'SELECT Id, ' + fieldName + ' FROM ' + targetObjectName;
                List<sObject> records = Database.query(query);
                for (sObject record : records) {
                    taggableRecord.put((String)record.get('Id'), (String)record.get(fieldName));
                }
            } 
            else {
                String query = (filterTarget != null) ? 
                    'SELECT Id FROM ' + targetObjectName + ' ' + filterTarget :
                    'SELECT Id FROM ' + targetObjectName;
                List<sObject> records = Database.query(query);
                for (sObject record : records) {
                    taggableRecord.put((String)record.get('Id'), (String)record.get('Id'));
                }
            }
        }
        return taggableRecord;
    }

    /*Purpose/Methods: This Method will void
      @Param : Id tagSettingRecordId, catalogIds and targetIds Param Will use to create junction object record.
      @return : void
    */
    public static void createJunctionObjectRecord(
        Id tagSettingRecordId, List<Id> catalogIds, Id targetIds
        ) {
        NBC_TagAway__Tag_Setting__c tagSetting = TagSettingDomain.getTagSettingData(
            tagSettingRecordId
        );
        String junctionObject = tagSetting.NBC_TagAway__Junction_Object__c;
        String junctionTargetField = tagSetting.NBC_TagAway__Junction_Target_Field__c;
        String junctionTagSettingId = tagSetting.NBC_TagAway__Junction_Tag_Setting_Field__c ;
        String junctionCatalogField = tagSetting.NBC_TagAway__Junction_Catalog_Field__c;
        String objectName = targetIds.getSObjectType().getDescribe().getName();
        String catalogObjectName = (String)tagSetting.NBC_TagAway__Catalog_Object__c;
        String targetObjectName = (String)tagSetting.NBC_TagAway__Target_Object__c;
        List<Sobject> junctionRecords = new List<Sobject>();
        Type junctionData = Type.forName('Schema.' + junctionObject);
        if (junctionData != null) {
            SObject obj;
            if (objectName != catalogObjectName) {
                for (Integer i = 0; i < catalogIds.size(); i++) {
                    obj = (SObject)junctionData.newInstance();
                    obj.put(junctionTagSettingId, tagSettingRecordId);
                    obj.put(junctionCatalogField, catalogIds[i]);
                    obj.put(junctionTargetField, targetIds);
                    junctionRecords.add(obj);
                }
            }
            else {
                for (Integer i = 0; i < catalogIds.size(); i++) {
                    obj = (SObject)junctionData.newInstance();
                    obj.put(junctionTagSettingId, tagSettingRecordId);
                    obj.put(junctionCatalogField, targetIds);
                    obj.put(junctionTargetField, catalogIds[i]);
                    junctionRecords.add(obj);
                }
            }
        }
        insert junctionRecords;
    }

    /*Purpose/Methods: This method returns a map of tagged records based on the tag setting and record ID.
      @Param : tagSettingId - the ID of the tag setting, recordId - the ID of the record
      @return : a map containing tagged records
    */
    public static Map<String, String> getTaggedRecord(Id tagSettingId, Id recordId) {
        Map<String, String> taggedRecord = new Map<String, String>();
        NBC_TagAway__Tag_Setting__c tagSetting = TagsettingDomain.getTagsettingData(tagSettingId);
        String junctionObject = tagSetting.NBC_TagAway__Junction_Object__c;
        String catalogDisplayField = tagSetting.NBC_TagAway__Catalog_Display_Field__c;
        String targetDisplayField = tagSetting.NBC_TagAway__Target_Display_Field__c;
        String catalogObjectName = tagSetting.NBC_TagAway__Catalog_Object__c;
        String targetObjectName = tagSetting.NBC_TagAway__Target_Object__c;
        String objectName = recordId.getSObjectType().getDescribe().getName();
        String catalogJunctionField = tagSetting.NBC_TagAway__Junction_Catalog_Field__c;
        String targetJunctionField = tagSetting.NBC_TagAway__Junction_Target_Field__c;
        if (!objectName.equals(catalogObjectName)) {
            String catalogQuery = 'SELECT ' + catalogJunctionField + ' FROM ' + junctionObject +
                ' WHERE ' + targetJunctionField + ' = :recordId';
            List<Id> catalogIds = new List<Id>();
            for (sObject record : Database.query(catalogQuery)) {
                catalogIds.add((Id) record.get(catalogJunctionField));
            }
            if (!catalogIds.isEmpty()) {
                String fieldName = catalogDisplayField != 'Id' ? catalogDisplayField : 'Id';
                String recordQuery = 'SELECT Id, ' + fieldName + ' FROM ' + catalogObjectName +
                    ' WHERE Id IN :catalogIds';
                List<sObject> records = Database.query(recordQuery);
                for (sObject record : records) {
                    taggedRecord.put((String) record.get('Id'), (String) record.get(fieldName));
                }
            }
        } 
        else if (!objectName.equals(targetObjectName)) {
            String targetQuery = 'SELECT ' + targetJunctionField +
                ' FROM ' + junctionObject +
                ' WHERE ' + catalogJunctionField + ' = :recordId';
            List<Id> targetIds = new List<Id>();
            for (sObject record : Database.query(targetQuery)) {
                targetIds.add((Id) record.get(targetJunctionField));
            }
            if (!targetIds.isEmpty()) {
                String fieldName = targetDisplayField != 'Id' ? targetDisplayField : 'Id';
                String recordQuery = 'SELECT Id, ' + fieldName +
                    ' FROM ' + targetObjectName +
                    ' WHERE Id IN :targetIds';
                List<sObject> records = Database.query(recordQuery);
                for (sObject record : records) {
                    taggedRecord.put((String) record.get('Id'), (String) record.get(fieldName));
                }
            }
        }
        return taggedRecord;
    }

    /*Purpose/Methods: This method deletes a junction object record based on the tag ID, catalog ID, and target ID.
      @Param : tagId - the ID of the tag, catalogId - the ID of the catalog, targetId - the ID of the target
      @return : a string indicating the status of the deletion
    */
    public static String deleteJunctionObjectRecord(Id tagId, Id catalogId, Id targetId) {
        NBC_TagAway__Tag_Setting__c tagSetting = TagsettingDomain.getTagsettingData(tagId);
        String objectName = catalogId.getSObjectType().getDescribe().getName();
        String junctionTagSettingId = tagSetting.NBC_TagAway__Junction_Tag_Setting_Field__c;
        String junctionObject = tagSetting.NBC_TagAway__Junction_Object__c;
        String catalogObjectName = tagSetting.NBC_TagAway__Catalog_Object__c;
        String targetObjectName = tagSetting.NBC_TagAway__Target_Object__c;
        String catalogJunctionField = tagSetting.NBC_TagAway__Junction_Catalog_Field__c;
        String targetJunctionField = tagSetting.NBC_TagAway__Junction_Target_Field__c;
        List<SObject> junctionObjects = new List<SObject>();
        String query;
        if (!objectName.equals(catalogObjectName)) {
            query = 'SELECT Id FROM ' + junctionObject + ' WHERE ' + 
                junctionTagSettingId + ' =:tagId ' + ' AND ' + catalogJunctionField + 
                ' =:targetId ' + ' AND ' + targetJunctionField + ' =:catalogId';
        }
        else if (!objectName.equals(targetObjectName)) {
            query = 'SELECT Id FROM ' + junctionObject + ' WHERE ' + 
                    junctionTagSettingId + ' =:tagId ' + ' AND ' + 
                    catalogJunctionField + ' =:catalogId ' + ' AND ' + 
                    targetJunctionField + ' =:targetId ';            
                    
        }
        junctionObjects = Database.query(query);
        if (!junctionObjects.isEmpty()) {
            delete junctionObjects;
            return 'Record Deleted';
        }
        return 'Something went Wrong';
    }
}