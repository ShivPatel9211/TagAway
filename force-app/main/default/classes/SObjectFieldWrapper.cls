/*******************************************************************************
* (c) Copyright 2023 Avenoir Technologies Pvt. Ltd. All rights reserved.
* Ticket Number: US2.2
--------------------------------------------------------------------------------
* Purpose: wrapped the data
--------------------------------------------------------------------------------
* Version History:
* VERSION     DEVELOPER NAME      DATE       DETAIL FEATURES
* 1.0         Akash Kumar     28/04/2023   Initial Development
*******************************************************************************/
public with sharing class SObjectFieldWrapper implements Comparable {
    @AuraEnabled
    public String label;
    @AuraEnabled
    public String name;
    @AuraEnabled
    public String type;

    /**
     * Purpose : Constructor is used to wrap the Api name and Label
     * @param : sObject Field Api name, Field Label and Field type
    */
    public SObjectFieldWrapper(String label, String fieldApiName, String fieldType) {
        this.label = label;
        this.name = fieldApiName;
        this.type = fieldType;
    }

    /**
     * Purpose : This method implements the "compareTo" method of the "Comparable" interface for
       comparing instances of the "SObjectFieldWrapper" class.
     * @param : Object
     * @return : Integer
    */
    public Integer compareTo(Object compareTo) {
        SObjectFieldWrapper compareToLabel = (SObjectFieldWrapper)compareTo;
        if (label == compareToLabel.label) return 0;
        if (label > compareToLabel.label) return 1;
        return -1;
    }
}