/*******************************************************************************
* (c) Copyright 2023 Avenoir Technologies Pvt. Ltd. All rights reserved.
* Created by: Santosh kumar
* Ticket Number: US1.2.3.0 && US2.4 && US2.8
--------------------------------------------------------------------------------
* Description: created lwc component for JunctionObject Selection and it Fields
--------------------------------------------------------------------------------
* Version History: (All changes and TA reworks should be entered as new row)
* VERSION     DEVELOPER NAME      DATE          DETAIL FEATURES
* 1.0         Santosh kumar     12/04/2023      Initial development
* 1.1       Manish Kumar Gupta  28/04/2023      Create ShowToast Function
* 1.2         Divya Khare       02/05/2023      Added CSS with static resource
* 1.3         Divya Khare       03/05/2023      Removed CSS with static resource
* 1.4       Chandgiram Baghel   15/05/2023      call genrateErrorMessage of tagAwayError component
* 1.4         Divya Khare       17/05/2023      Updated html file
* 1.5       Shiv Kr Chaudhary  16/06/2023      get previous saved record
*******************************************************************************/

import {LightningElement, track, wire, api} from 'lwc';
import {ShowToastEvent} from 'lightning/platformShowToastEvent';
import getJunctionObjectList from '@salesforce/apex/JunctionObjectSelectorController.getTaggableSObjects';
import getJunctionObjectField from '@salesforce/apex/JunctionObjectSelectorController.getSelectedJunObjectFields';
import SELECT_JUNCTION_OBJECT from '@salesforce/label/c.SELECT_JUNCTION_OBJECT';
import JUNCTION_TAG_SETTING_FIELD from '@salesforce/label/c.JUNCTION_TAG_SETTING_FIELD';
import JUNCTION_CATALOG_FIELD from '@salesforce/label/c.JUNCTION_CATALOG_FIELD';
import JUNCTION_TAG_DATE_FIELD from '@salesforce/label/c.JUNCTION_TAG_DATE_FIELD';
import JUNCTION_TARGET_FIELD from '@salesforce/label/c.JUNCTION_TARGET_FIELD';
import SELECT_JUNCTION_OBJECT_HELPTEXT from '@salesforce/label/c.SELECT_JUNCTION_OBJECT_HELPTEXT';
import JUNCTION_TAG_SETTING_FIELD_HELPTEXT from '@salesforce/label/c.JUNCTION_TAG_SETTING_FIELD_HELPTEXT';
import JUNCTION_CATALOG_FIELD_HELPTEXT from '@salesforce/label/c.JUNCTION_CATALOG_FIELD_HELPTEXT';
import JUNCTION_TAG_DATE_FIELD_HELPTEXT from '@salesforce/label/c.JUNCTION_TAG_DATE_FIELD_HELPTEXT';
import JUNCTION_TARGET_FIELD_HELPTEXT from '@salesforce/label/c.JUNCTION_TARGET_FIELD_HELPTEXT';
import ERROR_NAME from '@salesforce/label/c.ERROR_NAME';
import JUNCTION_FIELD_ERROR from '@salesforce/label/c.JUNCTION_FIELD_ERROR';
import { genrateErrorMessage } from 'c/tagAwayError';
import getTagSettingData from '@salesforce/apex/JunctionObjectSelectorController.getTagSettingData'

export default class JunctionObjectSelection extends LightningElement {

    label = {
        SELECT_JUNCTION_OBJECT,
        JUNCTION_TAG_SETTING_FIELD,
        JUNCTION_CATALOG_FIELD,
        JUNCTION_TAG_DATE_FIELD,
        JUNCTION_TARGET_FIELD,
        SELECT_JUNCTION_OBJECT_HELPTEXT,
        JUNCTION_TAG_SETTING_FIELD_HELPTEXT,
        JUNCTION_CATALOG_FIELD_HELPTEXT,
        JUNCTION_TAG_DATE_FIELD_HELPTEXT,
        JUNCTION_TARGET_FIELD_HELPTEXT
    }

    @api TagSettingId;
    @api selectedJunctionObject = null;
    @api selectedCatalogField =  null;
    @api selectedTagDateField =  null;
    @api selectedTagSettingField = null;
    @api selectedTargetField = null;
    allObjectsOptions = [];
    objectFieldList = [];

    get options() {
        return this.allObjectsOptions;
    }

    get fieldOptions () {
        return this.objectFieldList;
    }

    @wire(getJunctionObjectList) wiredJunctionObject({data, error}) {
        if (data) {
            let junctionObjectList = [];
            for (let index = 0; index < data.length; index++) {
                junctionObjectList.push(
                    {label : data[index].label, value : data[index].name}
                )
            }
            this.allObjectsOptions = junctionObjectList;
        }
        else if(error){
            genrateErrorMessage.call(this, ERROR_NAME, error, 'error');
        }
    }

    connectedCallback() {
        getTagSettingData({ tagSettingId : this.TagSettingId })
        .then(data => {
            this.selectedJunctionObject = data.NBC_TagAway__Junction_Object__c;
            if (this.selectedJunctionObject != null) {
                this.getFieldList(this.selectedJunctionObject);
            }
            this.selectedCatalogField = data.NBC_TagAway__Junction_Catalog_Field__c;
            this.selectedTagDateField = data.NBC_TagAway__Junction_Tag_Date_Field__c;
            this.selectedTagSettingField = data.NBC_TagAway__Junction_Tag_Setting_Field__c;
            this.selectedTargetField = data.NBC_TagAway__Junction_Target_Field__c;
        })
        .catch(error => {
            genrateErrorMessage.call(this, ERROR_NAME, error, 'error');
        })
    }

    handleJunctionObjectChange(event) {
        this.selectedJunctionObject = event.detail.value;
        this.getFieldList(this.selectedJunctionObject);
    }

    handleCatalogChange(event) {
        this.selectedCatalogField = event.detail.value;
    }
    handleTagDateChange(event) {
        this.selectedTagDateField = event.detail.value;
    }

    handleTagSettingChange(event) {
        this.selectedTagSettingField = event.detail.value;
    }

    handleTargetChange(event) {
        this.selectedTargetField = event.detail.value;
    }

    getFieldList(objectApiName) {
        getJunctionObjectField({objectApiName : objectApiName})
        .then(result => {
            let fieldList = [];
            for (let index = 0; index < result.length; index++) {
                fieldList.push({label : result[index].label, value : result[index].name})
            }
            this.objectFieldList = fieldList;
        })
        .catch(error => {
            genrateErrorMessage.call(this, ERROR_NAME, error, 'error');
        })
    }

    handleComboboxChange() {
        const comboboxes = this.template.querySelectorAll('lightning-combobox');
        let isEmpty = false;
        comboboxes.forEach((combobox) => {
            if (!combobox.value) {
                isEmpty = true;
            }
        });
        if (isEmpty) {
            this.dispatchEvent(new ShowToastEvent({
                title: 'Error',
                message: JUNCTION_FIELD_ERROR,
                variant: 'error'
            }));
        }
    }
}
