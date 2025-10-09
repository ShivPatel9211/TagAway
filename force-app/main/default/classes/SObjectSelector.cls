/*******************************************************************************
* (c) Copyright 2023 Avenoir Technologies Pvt. Ltd. All rights reserved.
* Ticket Number: US2.2
--------------------------------------------------------------------------------
* Purpose : Return the required result.
--------------------------------------------------------------------------------
* Version History:
* VERSION     DEVELOPER NAME      DATE       DETAIL FEATURES
* 1.0         Satish Yadav     27/04/2023   Initial Development
* 1.1         Akash Kumar      28/04/2023   Updated Method
*******************************************************************************/
public with sharing class SObjectSelector {

    /**
     * Purpose : Method to create a Map with key as Api Name of SObject and Value as Label of that
       SObject.
     * @param : NA
     * @return : Schema.SObjectType which have api name of SObject and label.
    */
    public List<Schema.SObjectType> getSObjectApiNameToLabel() {
        return Schema.getGlobalDescribe().values();
    }

    /**
     * Purpose : Method to create a Map with key as Api Name of Field and Value as Label of that
       field.
     * @param : Api name of sObject.
     * return Schema.SObjectField which have api name of field and label
    */
    public List<Schema.SObjectField> getSObjectFields(String objectApiName) {
        SObjectType objectType = Schema.getGlobalDescribe().get(objectApiName);
        return objectType.getDescribe().fields.getMap().values();
    }
}