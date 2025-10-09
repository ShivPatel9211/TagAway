/***********************************************************************
* (c) Copyright 2023 Avenoir Technologies Pvt. Ltd. All rights reserved.
* Ticket Number : US1.2.1.0
------------------------------------------------------------------------
* LWC Component : Created lwc component for TSW Target & Catalog Frontend Config
------------------------------------------------------------------------
* Version History:
* VERSION    DEVELOPER NAME        DATE         DETAIL FEATURES
* 1.0      Chandgiram Baghel   11/04/2023   Initial Development
* 1.1       Chandgiram Baghel   15/05/2023      call genrateErrorMessage of tagAwayError component
* 1.2       Shiv Kr Chaudhary  16/06/2023      get previous saved record
***********************************************************************/
import {LightningElement, wire, api, track} from 'lwc';
import getTargetCatalogApiNames from '@salesforce/apex/TargetCatalogSelectorController.getTargetCatalogLabelApiNames';
import CATALOG_OBJECT from '@salesforce/label/c.CATALOG_OBJECT';
import TARGET_OBJECT from '@salesforce/label/c.TARGET_OBJECT';
import TAG_SETTING_RECORD_ID from '@salesforce/label/c.TAG_SETTING_RECORD_ID';
import ERROR_NAME from '@salesforce/label/c.ERROR_NAME';
import CATALOG_OBJECT_TEXT from '@salesforce/label/c.CATALOG_OBJECT_TEXT';
import TARGET_OBJECT_TEXT from '@salesforce/label/c.TARGET_OBJECT_TEXT';
import { genrateErrorMessage } from 'c/tagAwayError';
import getTagSettingData from '@salesforce/apex/TargetCatalogSelectorController.getTagSettingData'

export default class TargetCatalogSelector extends LightningElement {

    @track catalogObjectOption = [];
    @track targetObjectOption = [];
    @track targetCatalogOption = [];
    @api tagSettingRecordId;
    @api selectedCatalogObjectValue;
    @api selectedTargetObjectValue;
    objectOption = [];
    label = {
        CATALOG_OBJECT,
        TARGET_OBJECT,
        TAG_SETTING_RECORD_ID,
        ERROR_NAME,
        CATALOG_OBJECT_TEXT,
        TARGET_OBJECT_TEXT
    };

    connectedCallback() {
        getTagSettingData({ tagSettingId : this.tagSettingRecordId })
        .then(data => {
            this.selectedCatalogObjectValue = data.NBC_TagAway__Catalog_Object__c;
            this.selectedTargetObjectValue = data.NBC_TagAway__Target_Object__c;
        })
        .catch(error => {
            genrateErrorMessage.call(this, ERROR_NAME, error, 'error');
        })
    }

    @wire(getTargetCatalogApiNames) getTargetCatalogApiNames({error, data}) {
        if (data) {
            this.objectOption = data;
            this.objectSelectionOption();
        }
        else if (error) {
            genrateErrorMessage.call(this, ERROR_NAME, error, 'error');
        }
    }

    objectSelectionOption() {
        let options = [];
        for (let index = 0; index < this.objectOption.length; index++) {
            options.push({
                label : this.objectOption[index].label, value : this.objectOption[index].name
            });
        }
        this.catalogObjectOption = options;
        this.targetObjectOption = options;
        this.targetCatalogOption = options;
    }

    handleTargetCatalogChange(event) {
        let selectedObjectName = event.target.label;
        let selectedValue = event.target.value;
        if (selectedObjectName.toString() === CATALOG_OBJECT.toString()) {
            this.selectedCatalogObjectValue = selectedValue;
            this.targetObjectOption =
                this.targetCatalogOption.filter(option => option.value !== selectedValue);
        }
        else if (selectedObjectName.toString() === TARGET_OBJECT.toString()) {
            this.selectedTargetObjectValue = selectedValue;
            this.catalogObjectOption =
                this.targetCatalogOption.filter(option => option.value !== selectedValue);
        }
    }
}