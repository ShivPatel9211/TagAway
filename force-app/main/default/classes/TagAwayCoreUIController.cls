/***********************************************************************
* (c) Copyright 2023 Avenoir Technologies Pvt. Ltd. All rights reserved.
* Ticket Number : US2.1
------------------------------------------------------------------------
* Class : Controller class for tagSetting and SObject named
* TagAwayCoreUIControllerTest.
* Test Class : SObjectControllerTest.cls
------------------------------------------------------------------------
* Version History:
* VERSION    DEVELOPER NAME        DATE         DETAIL FEATURES
   1.0       Chandgiram Baghel   04/27/2023   Initial Development
   2.0       Pooja Ahuja         12/05/2023   Added tagging action methods
***********************************************************************/
public class TagAwayCoreUIController {

    /**
     * Method is used to return the wrapped sObject data to the client side component to display
       requires options.
     * Annotation @AuraEnabled
     * @param tagSettingRecordId
     * return SObjectWrapper
     */
    @AuraEnabled
    public static TagSettingWrapper tagSettingData(Id tagSettingRecordId) {
       return TagSettingProcessor.getTagSettingWrappedData(tagSettingRecordId);
    }

    /**
     * Method is used to return the wrapped sObject data to the client side component to display
       requires options.
     * Annotation @AuraEnabled with (Cacheable=True)
     * @param  tagSettingRecordId, recordId
     * return List of SObjectWrapper
     */
    @AuraEnabled(cacheable = true)
    public static List<SObjectWrapper> getSObjectRecords(Id tagSettingRecordId, Id recordId) {
        return SObjectProcessor.getSobjectWrappedData(tagSettingRecordId, recordId);
    }

    /**
     * Method is used to call SobjectDomain.createJunctionObjectRecord to create junction object
       requires options.
     * Annotation @AuraEnabled
     * @param tagSettingRecordId, catalogIds, targetIds
     * return void
     */
    @AuraEnabled
    public static void createJunctionObject(
        Id tagSettingRecordId, List<Id> tagRecords, Id targetRecordIds
        ) {
        SObjectDomain.createJunctionObjectRecord(tagSettingRecordId, tagRecords, targetRecordIds);
    }

    /**
     * Method is used to get the tagged list of sObjects for a given tag setting and record.
     * Annotation @AuraEnabled with (Cacheable=False)
     * @param tagSettingId, recordId
     * return List of SObjectWrapper The wrapped sObject data.
     */
    @AuraEnabled(cacheable = false)
    public static List<SObjectWrapper> getTaggedList(Id tagSettingId, Id recordId) {
        return SObjectProcessor.processedTaggedList(tagSettingId, recordId);
    }

    /**
     * Method is used to delete a junction object record based on the tag ID, catalog ID, and target ID.
     * Annotation @AuraEnabled with (Cacheable=False)
     * @param tagId, catalogId, targetId
     * return String The status of the deletion.
     */
    @AuraEnabled(cacheable = false)
    public static String deleteJunctionObjectRecord(Id tagId, Id catalogId, Id targetId) {
        return SObjectDomain.deleteJunctionObjectRecord(tagId, catalogId, targetId);
    }
}