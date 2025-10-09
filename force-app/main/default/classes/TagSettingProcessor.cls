/**********************************************************************
* (c) Copyright 2023 Avenoir Technologies Pvt. Ltd. All rights reserved.
* Ticket Number : US2.1
--------------------------------------------------------------------------------
* Purpose/Methods : This class Will return wrapped data
* Utility Test Data : TagAwayCoreUIControllerTest.cls
--------------------------------------------------------------------------------
* Version History:
* VERSION     DEVELOPER NAME      DATE       DETAIL FEATURES
* 1.0         Chandiram baghel    27/04/2023   Initial Development
***********************************************************************/
public with sharing class TagSettingProcessor {

    /*Purpose: This Method  will get the wrapped the tagSetting object data
      @Param : Id tagSttingRecordId, This Param will use to get wrapped data
      @return : TagSettingWrapper
    */
    public static TagSettingWrapper getTagSettingWrappedData(Id tagSettingRecordId) {
        NBC_TagAway__Tag_Setting__c tagSetting =
            TagSettingDomain.getTagSettingData(tagSettingRecordId);
        TagSettingWrapper tagSettingWrapData =new TagSettingWrapper(
            tagSetting.NBC_TagAway__Catalog_Header_Label__c,
            tagSetting.NBC_TagAway__Target_Header_Label__c,
            tagSetting.NBC_TagAway__Catalog_Object__c,
            tagSetting.NBC_TagAway__Target_Object__c
        );
        return tagSettingWrapData;
    }
}