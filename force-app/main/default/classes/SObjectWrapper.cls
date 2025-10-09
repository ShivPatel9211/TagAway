/*******************************************************************************
* (c) Copyright 2023 Avenoir Technologies Pvt. Ltd. All rights reserved.
* Ticket Number: US2.2
--------------------------------------------------------------------------------
* Purpose: wrapped the data
--------------------------------------------------------------------------------
* Version History:
* VERSION     DEVELOPER NAME      DATE       DETAIL FEATURES
* 1.0         Satish Yadav      28/04/2023   Initial Development
* 1.0         Chandgiram baghel     28/04/2023   Initial Development
*******************************************************************************/
public with sharing class SObjectWrapper implements Comparable {
    @AuraEnabled
    public String label;
    @AuraEnabled
    public String name;
    @AuraEnabled
    public String recordId {get; set;}
    @AuraEnabled
    public String selectedFieldName {get; set;}

    /**
     * Purpose : Constructor is used to wrap the Api name and Label
     * @param : sObject Api name and sObject Label
    */
    public SObjectWrapper(String label, String apiName) {
        this.label = label;
        this.name = apiName;
        this.recordId = label;
        this.selectedFieldName = apiName;
    }

    /**
     * Purpose : This method implements the "compareTo" method of the "Comparable" interface for
       comparing instances of the "SObjectWrapper" class.
     * @param : Object
     * @return : Integer
    */
    public Integer compareTo(Object compareTo) {
        SObjectWrapper compareToLabel = (SObjectWrapper)compareTo;
        if (label == compareToLabel.label) return 0;
        if (label > compareToLabel.label) return 1;
        return -1;
    }
}