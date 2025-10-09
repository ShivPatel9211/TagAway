/**********************************************************************
* (c) Copyright 2023 Avenoir Technologies Pvt. Ltd. All rights reserved.
* Ticket Number : US1.2.2.1
--------------------------------------------------------------------------------
* Purpose : This class Will use to do Dml operation for test data.
--------------------------------------------------------------------------------
* Version History:
* VERSION     DEVELOPER NAME      DATE       DETAIL FEATURES
* 1.0         Satish Yadav      14/04/2023   Initial Development
************************************************************************/
@isTest
public class TagSettingTestHelper {

    /**
     * Purpose : This Method will test the Functionallity of use to DML operation for
       TestData TestData for TagSettingTestFactory class.
     * @param : Tag_Setting__c tagSetting, use to do insert Operation
     * @return : NA
    */
    public static Tag_Setting__c insertTagSetting(Tag_Setting__c tagSetting) {
        insert tagSetting;
        return tagSetting;
    }
}