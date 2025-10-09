/**********************************************************************
* (c) Copyright 2023 Avenoir Technologies Pvt. Ltd. All rights reserved.
* Ticket Number : US2.1
--------------------------------------------------------------------------------
* Purpose/Methods : This class Will use to do Dml operation for test data.
--------------------------------------------------------------------------------
* Version History:
* VERSION     DEVELOPER NAME      DATE       DETAIL FEATURES
* 1.0         Chandgiram baghel  10/05/2023   Initial Development
************************************************************************/
@isTest
public with sharing class SObjectTestFactoryHelper {

    /*Purpose/Methods: This Method will test the Functionallity of use to DML operation for
    TestData for SObjectTestFactory class.
      @Param : opportunityData, use to do insert Operation
      @return : opportunity
    */
    public static Opportunity createTargetObject(Opportunity opportunityData) {
        insert opportunityData;
        return opportunityData;
    }

    /*Purpose/Methods: This Method will test the Functionallity of use to DML operation for
      TestData TestData for SObjectTestFactoryTestFactory class.
      @Param : ContactData, use to do insert Operation
      @return : Contact
    */
    public static Contact createCatalogObject(Contact contactData) {
        insert contactData;
        return contactData;
    }
}