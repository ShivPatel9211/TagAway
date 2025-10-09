/***********************************************************************
* (c) Copyright 2023 Avenoir Technologies Pvt. Ltd. All rights reserved.
* Ticket Number : US2.1
------------------------------------------------------------------------
* Class : Wrapper class for wrap the tagSetting object data
* Test Class : TagAwayCoreUIControllerTest.cls
------------------------------------------------------------------------
* Version History:
* VERSION    DEVELOPER NAME        DATE         DETAIL FEATURES
   1.0       Chandgiram Baghel   04/27/2023   Initial Development
***********************************************************************/
public with sharing class TagSettingWrapper {

    @AuraEnabled
    public String catalogHeaderName {get; set;}
    @AuraEnabled
    public String targetHeaderName {get; set;}
    @AuraEnabled
    public String catalogObject {get; set;}
    @AuraEnabled
    public String targetObject {get; set;}
    /**
    * Purpose : Constructor takes six string parameters - catalogHeaderName, targetHeaderName
    * catalogObject, targetObject
    * @param : (String catalogHeaderName, String targetHeaderName,catalogObject, targetObject)
    */
    public TagSettingWrapper(
        String catalogHeaderName, String targetHeaderName, String catalogObject, String targetObject
        ) {
        this.catalogHeaderName = catalogHeaderName;
        this.targetHeaderName = targetHeaderName;
        this.catalogObject = catalogObject;
        this.targetObject = targetObject;
    }
}