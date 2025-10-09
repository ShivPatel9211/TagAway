/*******************************************************************************
*  Copyright 2023 Avenoir Technologies Pvt. Ltd. All rights reserved.
* Ticket Number : US1.2.2.1
--------------------------------------------------------------------------------
* Purpose : This class will return ObjectApiName and FieldName and FieldLabel of Object.
* Utility Test Class : TargetCatalogObjectSelectorCntrlTest.cls
--------------------------------------------------------------------------------
* Version History:
* VERSION     DEVELOPER NAME      DATE       DETAIL FEATURES
* 1.0         Satish Yadav      12/04/2023   Initial Development
* 1.1         Akash Kumar       28/04/2023   Update method
* 1.2         Shiv K Chaudhary  16/06/2023   Add getTagSettingRecord method
*******************************************************************************/
public with sharing class TargetCatalogObjectSelectorController {

    /**
     * Purpose : This Method will return List Of objectField And FieldLabel.
     * Annotation : @AuraEnabled(cacheable = true)
     * @param : String objectApiName, Param Will use to get Object Field And FieldLabel
     * @return : List of SObjectFieldWrapper
    */
    @AuraEnabled(cacheable = true)
    public static List<SObjectFieldWrapper> getFieldsName(String objectApiName) {
        return (new SObjectProcessor().getRelatedSObjectFields(objectApiName));
    }

    /**
    * Purpose : The method "getTagSettingRecord" is a static method that returns a
      tagSetting Record. 
    * Annotation : @AuraEnabled(cacheable = true)
    * @param : NA
    * @return : tagSetting record.
    */
    @AuraEnabled(cacheable = true)
    public static NBC_TagAway__Tag_Setting__c getTagSettingRecord(String tagSettingId) {
        try {
            return (TagSettingDomain.getTagSettingData(tagSettingId));
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }
}