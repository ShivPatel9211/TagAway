/**************************************************************************************************
 * (c) Copyright 2023 Avenoir Technologies Pvt. Ltd. All rights reserved.
* Ticket Number : US1.2.2.0 && US2.4 && US2.5
---------------------------------------------------------------------------------------------------
* Description: created lwc component for characteristics set up of selected Catalog Object and
* Target object.
---------------------------------------------------------------------------------------------------
* Version History:
* VERSION     DEVELOPER NAME      DATE          DETAIL FEATURES
* 1.0         Pooja Ahuja      18/04/2023      Initial development
* 1.1       Manish Kumar Gupta 28/04/2023      update Function
* 1.2         Divya Khare      02/05/2023      Added CSS with static resource
* 1.3         Divya Khare      03/05/2023      Removed CSS with static resource
* 1.4         Pooja Ahuja      03/05/2023      Added Refresh Apex method
* 1.5       Chandgiram Baghel  15/05/2023      call genrateErrorMessage of tagAwayError component
* 1.6       Shiv Kr Chaudhary  16/06/2023      get previous saved record
**************************************************************************************************/
import {LightningElement, api, track, wire} from 'lwc';
import {refreshApex} from '@salesforce/apex';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import getTagSettingData from '@salesforce/apex/TargetCatalogObjectSelectorController.getTagSettingRecord';
import getObjectFields from '@salesforce/apex/TargetCatalogObjectSelectorController.getFieldsName';
import PARENT_OBJECT_TYPE_LABEL from '@salesforce/label/c.PARENT_OBJECT_TYPE_LABEL';
import SELECT_CATALOG_OBJECT from '@salesforce/label/c.SELECT_CATALOG_OBJECT';
import SELECT_TARGET_OBJECT from '@salesforce/label/c.SELECT_TARGET_OBJECT';
import CATALOG_OBJECT_DISPLAY_FIELD from '@salesforce/label/c.CATALOG_OBJECT_DISPLAY_FIELD';
import TARGET_OBJECT_DISPLAY_FIELD from '@salesforce/label/c.TARGET_OBJECT_DISPLAY_FIELD';
import HELPTEXT_CATALOG_HEADER_LABEL from '@salesforce/label/c.HELPTEXT_CATALOG_HEADER_LABEL';
import HELPTEXT_TARGET_HEADER_LABEL from '@salesforce/label/c.HELPTEXT_TARGET_HEADER_LABEL';
import HELPTEXT_CATALOG_OBJECT_DISPLAY_FIELD from '@salesforce/label/c.HELPTEXT_CATALOG_OBJECT_DISPLAY_FIELD';
import HELPTEXT_TARGET_OBJECT_DISPLAY_FIELD from '@salesforce/label/c.HELPTEXT_TARGET_OBJECT_DISPLAY_FIELD';
import CATALOG_HEADER_LABEL from '@salesforce/label/c.CATALOG_HEADER_LABEL';
import TARGET_HEADER_LABEL from '@salesforce/label/c.TARGET_HEADER_LABEL';
import TARGET_TOGGLE from '@salesforce/label/c.TARGET_TOGGLE';
import CATALOG_TOGGLE from '@salesforce/label/c.CATALOG_TOGGLE';
import FILTER_FOR_SOME from '@salesforce/label/c.FILTER_FOR_SOME';
import FILTER_FOR_AND from '@salesforce/label/c.FILTER_FOR_AND';
import FILTER_LOGIC from '@salesforce/label/c.FILTER_LOGIC';
import ERROR_NAME from '@salesforce/label/c.ERROR_NAME';
import WHERE_CONDITION from '@salesforce/label/c.WHERE_CONDITION';
import CATALOG_OBJECT_FIELD from '@salesforce/label/c.CATALOG_OBJECT_FIELD';
import TARGET_OBJECT_FIELD from '@salesforce/label/c.TARGET_OBJECT_FIELD';
import OPERATOR from '@salesforce/label/c.OPERATOR';
import FIELD_VALUE from '@salesforce/label/c.FIELD_VALUE';
import APPLY_FILTER from '@salesforce/label/c.APPLY_FILTER';
import FILTER_TITLE from '@salesforce/label/c.FILTER_TITLE';
import FILTER_MESSAGE from '@salesforce/label/c.FILTER_MESSAGE';
import { fieldTypeToFilterCriteria } from './targetCatalogObjectSelectorHelper.js';
import { genrateErrorMessage } from 'c/tagAwayError';

export default class TargetCatalogObjectSelector extends LightningElement {

    selectObjectLabel;
    selectFieldLabel;
    objectHeaderLabel;
    helptextfieldHeader;
    helptextHeaderLabel;
    @api parentObjectType;
    @api tagSettingRecordId;
    @api selectedObjectName;
    @api selectedFieldName;
    @api objectHeader;
    @api itemList;
    selectedObjectFields = [];
    fieldOptions = [];
    wiredResults;
    toggleTagging = false;
    filterLogic = FILTER_LOGIC;
    filterButton = APPLY_FILTER;
    filterTitke = FILTER_TITLE;
    filterMessage = FILTER_MESSAGE;
    filterLogicOptions = [
        { label: FILTER_FOR_AND, value: 'AND' },
        { label: FILTER_FOR_SOME, value: 'OR' }
    ];
    keyIndex = 0;
    filterLabel;
    objectFieldData;
    fieldType;
    selectedFilterLogic = 'AND';
    @track buttonDisabled = false;
    @track filterRecords = 
        [{id : 0, fieldName: '', operatorValue: '', fieldValue: '', condition: WHERE_CONDITION}];
    operator = OPERATOR;
    fieldValueLabel = FIELD_VALUE;
    operatorOption;
    fieldTypeToFilterCriteria = fieldTypeToFilterCriteria;

    connectedCallback() {
        this.selectObjectLabel = this.parentObjectType === PARENT_OBJECT_TYPE_LABEL
            ? SELECT_CATALOG_OBJECT
            : SELECT_TARGET_OBJECT;
        this.selectFieldLabel = this.parentObjectType === PARENT_OBJECT_TYPE_LABEL
            ? CATALOG_OBJECT_DISPLAY_FIELD
            : TARGET_OBJECT_DISPLAY_FIELD;
        this.objectHeaderLabel = this.parentObjectType === PARENT_OBJECT_TYPE_LABEL
            ? CATALOG_HEADER_LABEL
            : TARGET_HEADER_LABEL;
        this.helptextHeaderLabel = this.parentObjectType === PARENT_OBJECT_TYPE_LABEL
            ? HELPTEXT_CATALOG_HEADER_LABEL
            : HELPTEXT_TARGET_HEADER_LABEL;
        this.helptextfieldHeader = this.parentObjectType === PARENT_OBJECT_TYPE_LABEL
            ? HELPTEXT_CATALOG_OBJECT_DISPLAY_FIELD
            : HELPTEXT_TARGET_OBJECT_DISPLAY_FIELD;
        this.filterLabel = this.parentObjectType === PARENT_OBJECT_TYPE_LABEL
            ? CATALOG_TOGGLE
            : TARGET_TOGGLE;
        this.targetCatalogFilterFieldLabel = this.parentObjectType === PARENT_OBJECT_TYPE_LABEL
            ? CATALOG_OBJECT_FIELD
            : TARGET_OBJECT_FIELD;

    }

    @wire(getTagSettingData, {tagSettingId : '$tagSettingRecordId'})
    getTagSetting(wiredResult) {
        this.wiredResults = wiredResult;
        const {data, error} = this.wiredResults;
        this.refreshData();
        if (data) {
            this.selectedObjectName = this.parentObjectType === PARENT_OBJECT_TYPE_LABEL
                ? data.NBC_TagAway__Catalog_Object__c
                : data.NBC_TagAway__Target_Object__c;
            this.objectFields();
            if (this.parentObjectType === PARENT_OBJECT_TYPE_LABEL) {
                this.selectedFieldName = data.NBC_TagAway__Catalog_Display_Field__c;
                this.objectHeader = data.NBC_TagAway__Catalog_Header_Label__c;
            }
            else {
                this.selectedFieldName = data.NBC_TagAway__Target_Display_Field__c;
                this.objectHeader = data.NBC_TagAway__Target_Header_Label__c;
            }
        }
        else if (error) {
            genrateErrorMessage.call(this, ERROR_NAME, error, 'error');
        }
    }

    refreshData() {
        refreshApex(this.wiredResults);
    }

    objectFields() {
    getObjectFields({objectApiName : this.selectedObjectName})
        .then(data => {
            this.objectFieldData = data;
            this.selectedObjectFields = data.map(field => ({
                label : field.label, value : field.name
            }));
        })
        .catch(error => {
            genrateErrorMessage.call(this, ERROR_NAME, error, 'error');
        });
    }

    onChangeOfDisplayField(event) {
       this.selectedFieldName = event.detail.value;
    }

    handleHeaderChange(event) {
        this.objectHeader = event.detail.value;
    }

    handleToggleTagging(event) {
        this.toggleTagging = event.target.checked;
    }

    handleFilterLogicChange(event) {
        this.selectedFilterLogic = event.target.value;
    }

    handleFieldChange(event) {
        let filterSelectedFieldName = event.target.value;
        const key = event.target.dataset.itemId;
        this.filterRecords[key].fieldName = filterSelectedFieldName;
        this.filterFeildType(filterSelectedFieldName);
        this.operatorOption = this.fieldTypeToFilterCriteria[this.fieldType];
    }

    filterFeildType(filterSelectedFieldName) {
        this.objectFieldData.map(field => {
            if (filterSelectedFieldName == field.name) {
                this.fieldType = field.type;
            }
        });
    }

    handleOperatorChange(event) {
        const key = event.target.dataset.itemId;
        this.filterRecords[key].operatorValue = event.target.value;
    }

    handleValueChange(event) {
        const key = event.target.dataset.itemId;
        if (event.target.value.toLowerCase() != 'null') {
        this.filterRecords[key].fieldValue = '\'' + event.target.value + '\'';
        }
        else {
            this.filterRecords[key].fieldValue = event.target.value;
        }
    }

    handleAddRow() {
        this.keyIndex++;
        this.filterRecords.push({
            id : this.keyIndex, fieldName: '', operatorValue: '', fieldValue: '', condition: this.selectedFilterLogic
         });
         this.buttonDisabled = false;
    }

    handleFilterClick() {
        this.itemList = '';
        this.filterRecords.map(record => {
            this.itemList += ' ' +
                record.condition + ' ' + record.fieldName + ' ' +  record.operatorValue + ' ' + record.fieldValue;
        });
        this.buttonDisabled = true;
        genrateErrorMessage.call(this, FILTER_TITLE, FILTER_MESSAGE, 'success');
    }
}
    
