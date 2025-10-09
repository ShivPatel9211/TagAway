/**********************************************************************
* (c) Copyright 2023 Avenoir Technologies Pvt. Ltd. All rights reserved.
* Ticket Number : US1.2.2.1
--------------------------------------------------------------------------------
* Purpose : This Class Wil Use generate TagSettingTestData.
--------------------------------------------------------------------------------
* Version History:
* VERSION     DEVELOPER NAME      DATE       DETAIL FEATURES
* 1.0         Satish Yadav      14/04/2023   Initial Development
* 1.0         Chandiram baghel      14/04/2023   Initial Development
***********************************************************************/
@isTest
public class TagSettingTestFactory {

    /**
     * Purpose : This Method will Generate Test Data For Return ObjectApiName
     * @param : String objectApiName this method will create tageSetting Object
     * @return : Tag_Setting__c
    */
    public static Tag_Setting__c createAndInsetTagsettingObject(String catalogObjectApiName,
        String targetObjectApiName) {
        Tag_Setting__c tagSetting = new Tag_Setting__c();
        tagSetting.NBC_TagAway__Catalog_Object__c = catalogObjectApiName;
        tagSetting.NBC_TagAway__Target_Object__c = targetObjectApiName;
        TagSettingTestHelper.insertTagSetting(tagSetting);
        return tagSetting;
    }

    /*Purpose: This Method will Generate Test Data For Return tagSetting data
      @Param : NA
      Return : NBC_TagAway__Tag_Setting__c
    */
    public static NBC_TagAway__Tag_Setting__c createTagSettingObject() {
        NBC_TagAway__Tag_Setting__c tagSetting = new NBC_TagAway__Tag_Setting__c();
        tagSetting.NBC_TagAway__Catalog_Object__c = 'Contact';
        tagSetting.NBC_TagAway__Target_Object__c = 'Opportunity';
        tagSetting.NBC_TagAway__Catalog_Display_Field__c = 'LastName';
        tagSetting.NBC_TagAway__Target_Display_Field__c = 'Name';
        tagSetting.NBC_TagAway__Junction_Object__c = 'OpportunityContactRole';
        tagSetting.NBC_TagAway__Junction_Catalog_Field__c = 'ContactId';
        tagSetting.NBC_TagAway__Junction_Target_Field__c = 'OpportunityId';
        tagSetting.NBC_TagAway__Junction_Tag_Setting_Field__c = 'CreatedById';
        TagSettingTestHelper.insertTagSetting(tagSetting);
        return tagSetting;
    }
}