/**********************************************************************
* (c) Copyright 2023 Avenoir Technologies Pvt. Ltd. All rights reserved.
* Ticket Number : US2.1
--------------------------------------------------------------------------------
* Purpose/Methods : This Class Wil Use generate sObject TestData.
--------------------------------------------------------------------------------
* Version History:
* VERSION     DEVELOPER NAME      DATE       DETAIL FEATURES
* 1.0         Chandgiram baghel   27/05/2023   Initial Development
***********************************************************************/
@isTest
public class SObjectTestFactory {

    /*Purpose: This Method will Generate Test Data By Created Target Object Record
    *@Param : NA
    *Return : List<Id>
    */
    public static List<Id> createTargetObject() {
        List<Id>   opportunitiesData= new List<Id>();
        Opportunity newOpportunity = new Opportunity();
        newOpportunity.Name = 'opp1';
        newOpportunity.StageName = 'Prospect';
        newOpportunity.CloseDate =  Date.today();
        SObjectTestFactoryHelper.createTargetObject(newOpportunity);
        opportunitiesData.add(newOpportunity.Id);
        return opportunitiesData;
    }

    /*Purpose: This Method will Generate Test Data For Return Create Catalog Record
    * @Param : NA
    *Return : List<Id>
    */
    public static List<Id> createCatalogObject() {
        List<Id> contactData = new List<Id>();
        Contact newContact = new Contact();
        newContact.FirstName = 'Test';
        newContact.LastName = 'Data';
        SObjectTestFactoryHelper.createCatalogObject(newContact);
        contactData.add(newContact.Id);
        return contactData;
    }
}