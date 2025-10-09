/*******************************************************************************
* (c) Copyright 2023 Avenoir Technologies Pvt. Ltd. All rights reserved.
* Ticket Number: US1.2.3.1
--------------------------------------------------------------------------------
* Purpose/Methods: Return the required result.
* Utility Test Class: JunctionObjectSelectorControllerTest.cls
--------------------------------------------------------------------------------
* Version History:
* VERSION     DEVELOPER NAME      DATE       DETAIL FEATURES
* 1.0         Akash Kumar      13/04/2023   Initial Development
* 1.2         Satish Yadav     28/04/2023      Update Method
* 1.3         Akash Kumar      28/04/2023      Update Method
* 1.3         Shiv K Chaudhary  16/06/2023   Add getTagSettingRecord method
*******************************************************************************/
public with sharing class JunctionObjectSelectorController {

    /**
     * Method is used to return the wrapped sObject data to the client side component to display
       requires options.
     * Annotation : @AuraEnabled with (Cacheable=True)
     * @param Na
     * return List of SObjectWrapper
    */
    @AuraEnabled(cacheable = true)
    public static List<SObjectWrapper> getTaggableSObjects() {
        return (new SObjectProcessor().getRelatedSObjects());
    }

    /**
     * Method is used to return the wrapped Selected sObject Fields data to Client side Component
       to display required Options.
     * Annotation : @AuraEnabled with (Cacheable=True)
     * @param objectApiName: Api name of sObject.
     * return List of SObjectFieldWrapper
    */
    @AuraEnabled(cacheable = true)
    public static List<SObjectFieldWrapper> getSelectedJunObjectFields(String objectApiName) {
        return (new SObjectProcessor().getRelatedSObjectFields(objectApiName));
    }

    /**
    * Purpose : The method "getTagSettingData" is a static method that returns a
      tagSetting Record. 
    * Annotation : @AuraEnabled
    * @param : NA
    * @return : tagSetting record.
    */
    @AuraEnabled
    public static NBC_TagAway__Tag_Setting__c getTagSettingData(String tagSettingId) {
        try {
            return (TagSettingDomain.getTagSettingData(tagSettingId));
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }
}