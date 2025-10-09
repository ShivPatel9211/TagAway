/**********************************************************************
* (c) Copyright 2023 Avenoir Technologies Pvt. Ltd. All rights reserved.
* Ticket Number : US1.2.2.1
--------------------------------------------------------------------------------
* Purpose : This class Will Return TagSetting ObjectApiName
* Utility Test Data : TagSettingTestFactory.cls
--------------------------------------------------------------------------------
* Version History:
* VERSION     DEVELOPER NAME         DATE       DETAIL FEATURES
* 1.0         Satish Yadav         13/04/2023   Initial Development
* 1.0         Chandgiram Baghel    13/04/2023   Initial Development
* 1.1         Manish Kumar Gupta   19/05/2023   Created getTagSettings
* 1.2         Shiv Kumar Chaudhary 16/06/2023   update getTagSettings
* 1.2         Shiv Kumar Chaudhary 16/06/2023   remove getSelectedObject
**********************************************************************/
public with sharing class TagSettingDomain {

    /**
     * Purpose : This Method will return Object Api Name.
     * @param : String tagSettingRecordId, Param Will use to get ObjectApiName
     * @return : ObjectApiName
    */
    public Tag_Setting__c getSelectedObject(String tagSettingRecordId) {
        if (tagSettingRecordId != null) {
            Tag_Setting__c tagSetting = [
                SELECT
                    NBC_TagAway__Catalog_Object__c,
                    NBC_TagAway__Target_Object__c
                FROM
                    Tag_Setting__c
                WHERE
                    Id =:TagSettingRecordId
            ];
            return tagSetting;
        }
        else {
            return null;
        }
    }

     /*Purpose/Methods: This Method will return NBC_TagAway__Tag_Setting__c Object.
      @Param : String tagSettingRecordId, Param Will use to get NBC_TagAway__Tag_Setting__c
      @return : NBC_TagAway__Tag_Setting__c
    */
    public static NBC_TagAway__Tag_Setting__c getTagSettingData(Id tagSettingRecordId) {
        NBC_TagAway__Tag_Setting__c tagSetting = null;
        if (tagSettingRecordId != null) {
            tagSetting  = [
                SELECT
                    NBC_TagAway__Catalog_Object__c,
                    NBC_TagAway__Target_Object__c,
                    NBC_TagAway__Junction_Object__c,
                    NBC_TagAway__Catalog_Display_Field__c,
                    NBC_TagAway__Target_Display_Field__c,
                    NBC_TagAway__Catalog_Header_Label__c,
                    NBC_TagAway__Junction_Catalog_Field__c,
                    NBC_TagAway__Junction_Tag_Setting_Field__c,
                    NBC_TagAway__Target_Header_Label__c,
                    NBC_TagAway__Junction_Target_Field__c,
                    NBC_TagAway__Catalog_Filter_Logic__c,
                    NBC_TagAway__Target_Filter_Logic__c,
                    NBC_TagAway__Junction_Tag_Date_Field__c
                FROM
                    NBC_TagAway__Tag_Setting__c
                WHERE
                    Id =: tagSettingRecordId
            ];
        }
        return tagSetting;
    }

    /*Purpose/Methods: This Method will return List of NBC_TagAway__Tag_Setting__c Object.
      @Annotations : @AuraEnabled(cacheable = true)
      @Param : String tagSettingRecordId, String recordId Param Will use to get NBC_TagAway__Tag_Setting__c
      @return : List<NBC_TagAway__Tag_Setting__c>
    */
    @AuraEnabled(cacheable = true)
    public static List<NBC_TagAway__Tag_Setting__c> getTagSettings(
        String tagSettingId, String recordId
    ) {
        if (tagSettingId == Null) {
            Id sObjectId = Id.valueOf(recordId);
            String sObjectName = sObjectId.getSObjectType().getDescribe().getName();
            List<NBC_TagAway__Tag_Setting__c> tagSettingsData = [
                SELECT
                    Id
                FROM
                    NBC_TagAway__Tag_Setting__c
                WHERE
                    NBC_TagAway__Target_Object__c =: sObjectName OR
                    NBC_TagAway__Catalog_Object__c =: sObjectName
            ];
            return tagSettingsData;
        }
        else
        {
            List<NBC_TagAway__Tag_Setting__c> tagSettingsData = [
                SELECT
                    Id
                FROM
                    NBC_TagAway__Tag_Setting__c
                where
                    Id =:tagSettingId
            ];
            return tagSettingsData;
        }
    }
}