/***********************************************************************
* (c) Copyright 2023 Avenoir Technologies Pvt. Ltd. All rights reserved.
* Ticket Number : US1.2.1.1
------------------------------------------------------------------------
* Class : It is used to test Controller class named as TargetCatalogSelectorControllerTest.
------------------------------------------------------------------------
* Version History:
* VERSION    DEVELOPER NAME        DATE         DETAIL FEATURES
   1.0      Manish Kumar Gupta    14/04/2023   Initial Development
***********************************************************************/
@isTest
private class TargetCatalogSelectorControllerTest {

    /**
    * Purpose : This method named "getTagetCatalogLabelApiNamesTest" that tests the functionality
      of the "getTagetCatalogLabelApiNames" method of the "TargetCatalogSelectorController" class.
    * Annotation : @isTest
    * @params : NA
    */
    @isTest
    private static void getTargetCatalogLabelApiNamesTest() {
        List<SObjectWrapper> actualWrappers =
            TargetCatalogSelectorController.getTargetCatalogLabelApiNames();
        System.assert(actualWrappers.size() > 0);
        System.assertNotEquals(actualWrappers.size(), 0,'List should not be empty');
    }
}