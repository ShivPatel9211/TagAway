/***********************************************************************
* (c) Copyright 2023 Avenoir Technologies Pvt. Ltd. All rights reserved.
* Ticket Number : US2.1
------------------------------------------------------------------------
* Class : It is used to test Controller class named as TagAwayCoreUIController.
------------------------------------------------------------------------
* Version History:
* VERSION    DEVELOPER NAME        DATE         DETAIL FEATURES
   1.0      Chandgiram Baghel    27/14/2023   Initial Development
   2.0       Pooja Ahuja         12/05/2023   Added test methods for tagging actions
***********************************************************************/
@isTest
public class TagAwayCoreUIControllerTest {

    /*
    * Purpose : This method named "testTagSettingData" that tests the
    *functionality of the "TagSettingData" method of the
    *"TagAwayCoreUIController" class.
    * Annotation : @isTest
    * @params : NA
    */
    @isTest
    public static void testTagSettingData() {
        NBC_TagAway__Tag_Setting__c tagSetting = TagSettingTestFactory.createTagSettingObject();
		TagSettingWrapper result = TagAwayCoreUIController.tagSettingData(tagSetting.Id);
        System.assertNotEquals(null, result);
    }

    /**
    * Purpose : This method named "testgetSObjectRecords" that tests the
    * functionality of the "getSObjectRecords" method of the"TagAwayCoreUIController" class.
    * Annotation : @isTest
    * @params : NA
    */
    @isTest
    public static void testgetSObjectRecords() {
        NBC_TagAway__Tag_Setting__c tagSetting = TagSettingTestFactory.createTagSettingObject();
        List<Id> targetIds = SObjectTestFactory.createTargetObject();
        List<Id> catalogIds = SObjectTestFactory.createCatalogObject();
		List<SobjectWrapper> result = TagAwayCoreUIController.getSObjectRecords(
            tagSetting.Id, targetIds[0]
        );
        System.assertNotEquals(null, result);
        result = TagAwayCoreUIController.getSObjectRecords(tagSetting.Id, catalogIds[0]);
        System.assertNotEquals(null, result);
    }

    /**
    * Purpose : This method named "testCreateJunctionObject" that tests the
      functionality of the "createJunctionObject" method of the
      "TagAwayCoreUIController" class.
    * Annotation : @isTest
    * @params : NA
    */
    @isTest
    public static void testCreateJunctionObject() {
        NBC_TagAway__Tag_Setting__c tagSetting = TagSettingTestFactory.createTagSettingObject();
        List<Id> targetIds = SObjectTestFactory.createTargetObject();
        List<Id> catalogIds = SObjectTestFactory.createCatalogObject();
        try {
            TagAwayCoreUIController.createJunctionObject(tagSetting.Id, catalogIds, targetIds[0]);
        }
        catch(Exception e) {
            e.getMessage();
        }
    }

    /**
    * Purpose : This method named "testgetTaggedList" that tests the
    * functionality of the "getTaggedList" method of the"TagAwayCoreUIController" class.
    * Annotation : @isTest
    * @params : NA
    */
    @isTest
    public static void testgetTaggedList() {
        NBC_TagAway__Tag_Setting__c tagSetting = TagSettingTestFactory.createTagSettingObject();
        List<Id> targetIds = SObjectTestFactory.createTargetObject();
        List<Id> catalogIds = SObjectTestFactory.createCatalogObject();
		List<SobjectWrapper> result = TagAwayCoreUIController.getTaggedList(
            tagSetting.Id, targetIds[0]
        );
        System.assertNotEquals(null, result);
        result = TagAwayCoreUIController.getTaggedList(
            tagSetting.Id, catalogIds[0]
        );
        System.assertNotEquals(null, result);
    }

    /**
    * Purpose : This method named "testdeleteJunctionObjectRecord" that tests the
    * functionality of the "deleteJunctionObjectRecord" method of the"TagAwayCoreUIController" class.
    * Annotation : @isTest
    * @params : NA
    */
    @isTest
    public static void testdeleteJunctionObjectRecord() {
        NBC_TagAway__Tag_Setting__c tagSetting = TagSettingTestFactory.createTagSettingObject();
        List<Id> targetIds = SObjectTestFactory.createTargetObject();
        List<Id> catalogIds = SObjectTestFactory.createCatalogObject();
		String result = TagAwayCoreUIController.deleteJunctionObjectRecord(
            tagSetting.Id, catalogIds[0], targetIds[0]
        );
        System.assertNotEquals('Something went Wrong', result, 'Something went wrong');
        System.assertEquals('Record Deleted', result, 'Record not deleted');
        result = TagAwayCoreUIController.deleteJunctionObjectRecord(
            tagSetting.Id, catalogIds[0], targetIds[0]
        );
        System.assertNotEquals('Something went Wrong', result, 'Something went wrong');
        System.assertEquals('Record Deleted', result, 'Record not deleted');
    }
}