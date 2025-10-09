/*******************************************************************************
* (c) Copyright 2023 Avenoir Technologies Pvt. Ltd. All rights reserved.
* Ticket Number: US1.2.3.1
--------------------------------------------------------------------------------
* Purpose : Test class for JunctionObjectSelectorController
--------------------------------------------------------------------------------
* Version History:
* VERSION    DEVELOPER NAME        DATE         DETAIL FEATURES
   1.0        Akash Kumar        14/04/2023    Initial Development
   1.1        Akash Kumar        28/04/2023    Update Assert Statement
*******************************************************************************/
@isTest
public class JunctionObjectSelectorControllerTest {

    /**
     * Purpose : Method is used to test the sObject Wrapped List with Api name and Label
     * @Annotation : @isTest
     * @param : Na
    */
	@isTest
    public static void testGetJunctionObjectSelector() {
        List<SObjectWrapper> sObjectApiNametoLabel =
            JunctionObjectSelectorController.getTaggableSObjects();
        System.assertNotEquals(1, sObjectApiNametoLabel.size(), 'List size doesnot match');
        System.assertEquals('Account', sObjectApiNametoLabel[0].label, 'sObject name Match');
    }

    /**
     * Purpose : Method is used to test the Field Wrapped List with Api name and Label
     * @Annotation : @isTest
     * @param : Na
    */
    @isTest
    public static void testGetJunctionObjectSelectorField() {
        List<SObjectFieldWrapper> fieldApiNametoLabel =
            JunctionObjectSelectorController.getSelectedJunObjectFields('Account');
        System.assertNotEquals(1, fieldApiNametoLabel.size(), 'List size doesnot match');
        System.assertEquals(
            'Account Description', fieldApiNametoLabel[0].label, 'JunObject Field match'
        );
    }
}