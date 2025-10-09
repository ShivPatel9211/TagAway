/*******************************************************************************
* (c) Copyright 2023 Avenoir Technologies Pvt. Ltd. All rights reserved.
* Ticket Number: US2.2
--------------------------------------------------------------------------------
* Purpose/Methods: Return the required result.
--------------------------------------------------------------------------------
* Version History:
* VERSION     DEVELOPER NAME        DATE            DETAIL FEATURES
* 1.0         Satish Yadav          27/04/2023      Initial Development
* 1.1         Akash Kumar           28/04/2023      Initial Development
* 1.1         Chandiram baghel      28/04/2023      Initial Development
* 1.2         Divya Khare           17/05/2023      Remove unwanted sobject
*******************************************************************************/
public with sharing class SObjectProcessor {

    /**
     * purpose : This method is used to add the Standard SObjects based on a custom metadata
       type, sort the remaining SObject based on their labels, and returns the sorted list.
     * @param : NA
     * @return : wrapped List of type SObjectWrapper.
    */
    public List<SObjectWrapper> getRelatedSObjects() {
        List<SObjectWrapper> sobjectApiNameToLabel = new List<SObjectWrapper>();
        for (Schema.SObjectType sobjectType : new SObjectSelector().getSObjectApiNameToLabel()) {
            Schema.DescribeSObjectResult sobjectDescribe = sobjectType.getDescribe();
            if (sobjectDescribe.isAccessible()) {
                if (NBC_TagAway__Taggable_Standard_Object__mdt.getInstance(
                    sobjectDescribe.getName().toUpperCase()) != null 
                ) {
                    sobjectApiNameToLabel.add(
                        new SObjectWrapper(
                            sobjectDescribe.getLabel(),
                            sobjectDescribe.getName()
                        )
                    );
                }
                else if (sobjectDescribe.isCustom() && !sobjectDescribe.isCustomSetting() 
                            && !(sobjectDescribe.getName().contains('__mdt'))
                        ) {
                            sobjectApiNameToLabel.add(
                                new SObjectWrapper(
                                    sobjectDescribe.getLabel(),
                                    sobjectDescribe.getName()
                                )
                            );
                }
            }
        }
        sobjectApiNameToLabel.sort();
        return sobjectApiNameToLabel;
    }

    /**
     * purpose : This method is used to filter out unwanted fields based on a custom metadata
       type, sort the remaining fields based on their labels, and returns the sorted list
     * @param : Api name of sObject.
     * @return : wrapped List of type SObjectFieldWrapper.
    */
    public List<SObjectFieldWrapper> getRelatedSObjectFields(
        String objectApiName
    ) {
        List<SObjectFieldWrapper> fieldApiNameToFieldType =
            new List<SObjectFieldWrapper>();
        for (Schema.SObjectField fields : new SObjectSelector().getSObjectFields(
            objectApiName
        )) {
            Schema.DescribeFieldResult  objectFieldResult = fields.getDescribe();
            if (objectFieldResult.isAccessible()) {
                if (NBC_TagAway__Unwanted_SObject_Fields__mdt.getInstance(
                    objectFieldResult.getName().toUpperCase()) == null
                ) {
                    fieldApiNameToFieldType.add(
                        new SObjectFieldWrapper(
                            objectFieldResult.getLabel(),
                            objectFieldResult.getName(),
                            objectFieldResult.getType().name()
                        )
                    );
                }
            }
        }
        fieldApiNameToFieldType.sort();
        return fieldApiNameToFieldType;
    }

    /*Purpose: This Method  will get the wrapped the SObjectWrapper records
      @Param : Id tagSttingRecordId, recordId This Param will use to get wrapped data
      @return : List<SObjectWrapper>
    */
    public static List<SObjectWrapper> getSobjectWrappedData(Id tagSettingRecordId, Id recordId) {
        Map<String,String> sObjectRecords = SObjectDomain.getTaggableRecord(
            tagSettingRecordId, recordId
        );
        List<SObjectWrapper> sObjectWrappedRecords = new List<SObjectWrapper>();
        for (String id : sObjectRecords.keySet()) {
            SObjectWrapper sObjectWrappedData = new SObjectWrapper(
                id, sObjectRecords.get(id)
            );
        	sObjectWrappedRecords.add(sObjectWrappedData);
        }
        return sObjectWrappedRecords;
    }

    /*Purpose: This Method  will get the wrapped SObjectWrapper records
      @Param : Id tagSttingId, recordId
      @return : List<SObjectWrapper>
    */
    public static List<SObjectWrapper> processedTaggedList(Id tagSettingId, Id recordId) {
        Map<String, String> taggedRecords = SObjectDomain.getTaggedRecord(
            tagSettingId, recordId
        );
        List<SObjectWrapper> processedList = new List<SObjectWrapper>();
        for (String id : taggedRecords.keySet()) {
            SObjectWrapper wrapper = new SObjectWrapper(id, taggedRecords.get(id));
            processedList.add(wrapper);
        }
        return processedList;
    }
}