/*******************************************************************************
* (c) Copyright 2023 Avenoir Technologies Pvt. Ltd. All rights reserved.
* Ticket Number : US1.2.1.1
--------------------------------------------------------------------------------
* Class : Controller class for Target and Catalog object selector named
  TargetCatalogSelectorController.
* Test Class : TargetCatalogSelectorControllerTest.cls
--------------------------------------------------------------------------------
* Version History:
* VERSION    DEVELOPER NAME        DATE         DETAIL FEATURES
* 1.0      Manish Kumar Gupta    14/04/2023    Initial Development
* 1.1      Satish Yadav          27/26/2023    Update method
* 1.2      Shiv K Chaudhary      16/06/2023    Add getTagSettingRecord method
*******************************************************************************/
public with sharing class TargetCatalogSelectorController {

    /**
    * Purpose : The method "getSObjectWrappedLabelToApiNames" is a static method that returns a
      list of SObjectWrapper objects. It used to return the processed or wrapped
      SObject data to the client side component to display required options on target and catalog.
    * Annotation : @AuraEnabled(cacheable = true)
    * @param : NA
    * @return : List of SObjectWrapper instances.
    */
    @AuraEnabled(cacheable = true)
    public static List<SObjectWrapper> getTargetCatalogLabelApiNames() {
        return (new SObjectProcessor().getRelatedSObjects());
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