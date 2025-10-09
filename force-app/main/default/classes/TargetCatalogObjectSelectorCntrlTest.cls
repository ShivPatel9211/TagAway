/*******************************************************************************
* Copyright 2023 Avenoir Technologies Pvt. Ltd. All rights reserved.
* Ticket Number : US1.2.2.1
--------------------------------------------------------------------------------
* Purpose : It is used to  Test the TargetCatalogObjectSelectorController Class.
--------------------------------------------------------------------------------
* Version History:
* VERSION     DEVELOPER NAME      DATE       DETAIL FEATURES
* 1.0         Satish Yadav      14/04/2023   Initial Development
*******************************************************************************/
@isTest
public class TargetCatalogObjectSelectorCntrlTest {

    /**
     * Purpose : This Method will test the Functionallity of TargetCatalogObjectSelectorCntrollar 
       class for positive a case.
     * @param : NA
     * @return : NA
    */
    @isTest
    public static void testGetobjectAPIName() {
        Tag_Setting__c expectedTagSettingRecord =
            TagSettingTestFactory.createAndInsetTagsettingObject('Account', 'Contact');
        Test.startTest();
        Tag_Setting__c actualTagSettingRecord =
            TargetCatalogObjectSelectorController.getTagSettingRecord(
                expectedTagSettingRecord.Id
            );
        Test.stopTest();
        System.assertEquals(expectedTagSettingRecord, actualTagSettingRecord);
        System.assertNotEquals(null, actualTagSettingRecord);
    }

    /**
     * purpose : This Method will test the Functionallity of TargetCatalogObjectSelectorCntrollar 
       class for Negative cases.
     * @param : NA
     * @return : NA
    */
    @isTest
    public static void testGetobjectAPINameNullcase() {
        Test.startTest();
        Tag_Setting__c tagSettingRecord =
            TargetCatalogObjectSelectorController.getTagSettingRecord(null);
        Test.stopTest();
        System.assertEquals(null, tagSettingRecord);
    }

    /**
     * Purpose : This Method will test the Functionallity of TargetCatalogObjectSelectorCntrollar 
       class positive and Negative case.
     * @param : NA
     * @return : NA
    */
    @isTest
    public static void testGetobjectFieldAndLabelName() {
        List<SObjectFieldWrapper> actualFields =
            TargetCatalogObjectSelectorController.getFieldsName('Contact');
        System.assert( actualFields.size() > 0);
        System.assertNotEquals( actualFields.size(), 0,'List Should not be empty');
    }
}