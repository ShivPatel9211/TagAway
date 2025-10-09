/**************************************************************************************************
 * (c) Copyright 2023 Avenoir Technologies Pvt. Ltd. All rights reserved.
* Ticket Number : US2.1.0
---------------------------------------------------------------------------------------------------
* Description: Lightning Web Component for parent tagging using a predefined set of tags.
---------------------------------------------------------------------------------------------------
* Version History:
* VERSION     DEVELOPER NAME      DATE          DETAIL FEATURES
* 1.0         Santosh kumar     04/05/2023      Initial development
* 1.1         Santosh kumar     15/05/2023      Initial development
* 1.2         Divya Khare       23/06/2023      UI fix Add selected
**************************************************************************************************/

import { LightningElement,api,wire,track } from 'lwc';
import { NavigationMixin } from 'lightning/navigation';
import {ShowToastEvent} from 'lightning/platformShowToastEvent';
import recordCreatedTitle from '@salesforce/label/c.JunctionObjectRecordCreatedToastTitle'
import recordCreatedError from '@salesforce/label/c.JunctionObjectRecordCreatedError'
import getSObjectRecords from '@salesforce/apex/TagAwayCoreUIController.getSObjectRecords';
import getTaggedList from '@salesforce/apex/TagAwayCoreUIController.getTaggedList';
import deleteJunctionObjectRecord from '@salesforce/apex/TagAwayCoreUIController.deleteJunctionObjectRecord';
import tagSettingData from '@salesforce/apex/TagAwayCoreUIController.tagSettingData';
import ERROR_NAME from '@salesforce/label/c.ERROR_NAME';
import DISPLAY_FIELD_NULL from '@salesforce/label/c.DISPLAY_FIELD_NULL';
import { genrateErrorMessage } from 'c/tagAwayError';
import junctionObjectRecord from '@salesforce/apex/TagAwayCoreUIController.createJunctionObject'
export default class TagAwayCoreUI extends  NavigationMixin(LightningElement) {
    selectedCheckbox = [];
    displayCheckbox = false;
    @api addTag;
    @api removeTag;
    @api targetRecordId;
    @api tagSettingId ;
    @api objectApiName;
    tagSetting
    headerName;
    @track allrecords = [];
    @track filterRecords;
    @track taggedList = [];
    isDataFetched = false;

    connectedCallback() {
        tagSettingData({tagSettingRecordId : this.tagSettingId})
        .then(result  => {
            this.tagSetting = result ;
            if (this.tagSetting.targetObject == this.objectApiName) {
                this.headerName = this.tagSetting.catalogHeaderName;
            }
            else {
                this.headerName = this.tagSetting.targetHeaderName;
            }
        })
        .catch(error => {
            genrateErrorMessage.call(this, ERROR_NAME, error, 'error');
        });

        // get the list of Tagged Record or JunctionCreated Records
        this.getTaggedRecordList();
        
    }
    
    /*Purpose: This Method  get List of Tagged Records
      @Param : String tagSettingId, String recordId, 
      @return : List of TaggedRecords
    */
    getTaggedRecordList() {
        getTaggedList({tagSettingId : this.tagSettingId, recordId : this.targetRecordId})
        .then(result  => {
            this.isDataFetched = true;
            for (let index = 0; index < result.length; index++) {
                if (result[index].selectedFieldName){
                    this.taggedList.push({
                        selectedFieldName : result[index].selectedFieldName, 
                        recordId : result[index].recordId
                    });
                }
                else {
                    this.taggedList.push({
                        selectedFieldName : result[index].recordId + ' ' + DISPLAY_FIELD_NULL,
                        recordId : result[index].recordId
                    });
                }
            }
            this.getTaggableRecord();
        })
        .catch(error => {
            genrateErrorMessage.call(this, ERROR_NAME, error, 'error');
        });
    }

    getTaggableRecord(){
        getSObjectRecords({tagSettingRecordId : this.tagSettingId, recordId : this.targetRecordId})
        .then(data => {
            if (this.isDataFetched) {
                let recordsList = data;
                for (let index = 0; index < recordsList.length; index++) {
                    if (recordsList[index].selectedFieldName) {
                        this.allrecords.push({
                            label : recordsList[index].selectedFieldName,
                            value : recordsList[index].recordId
                        });
                    }
                    else {
                        this.allrecords.push({
                            label : recordsList[index].recordId + ' ' + DISPLAY_FIELD_NULL,
                            value : recordsList[index].recordId
                        });
                    }
                }
                this.filterRecords = this.allrecords;
                this.filterRecords = this.filterRecords.filter((object) => {
                    let flag = true;
                    for (let i = 0; i < this.taggedList.length;i++) {
                        if (object.value ===  this.taggedList[i].recordId) {
                            flag = false;
                            break;
                        }
                    }
                    return flag;
                })
            }
        })
        .catch(error => {
            genrateErrorMessage.call(this, ERROR_NAME, error, 'error');
        })
    }

    get options() {
        return this.filterRecords;
    }

    get selectedValues() {
        return this.selectedCheckbox.join(',');
    }

    handleChange(event) {
        this.selectedCheckbox = event.detail.value;
    }

    handleFocus(event) {
        this.displayCheckbox = true;
    }

    handleClear(event) {
        this.selectedCheckbox = [];
    }

    handleNavigation(event) {
        let recordId = event.target.name;
        this[NavigationMixin.Navigate]({
            type: 'standard__recordPage',
            attributes: {
              recordId: recordId,
              actionName: 'view'
            }
        }, true);
    }

    handleAddSelected(event) {
        if(this.selectedCheckbox.length > 0) {
            this.createJunctionObjectRecord(this.tagSettingId,this.selectedCheckbox,this.targetRecordId)
        }
        this.selectedCheckbox = [];
    }
    
    /*Purpose: This Method  will create junctionObject Records
      @Param : String tagSettingId, String tagRecords, String targetId
      @return : Dispatch ToastMessage
    */
    createJunctionObjectRecord(tagSettingId, tagRecords, targetId) {
        junctionObjectRecord({ tagSettingRecordId : tagSettingId, tagRecords : tagRecords, targetRecordIds : targetId})
        .then(result => {
            let updatedTaggedList = this.taggedList ;
            let updatedFilterRecords = this.filterRecords;
            for (let i = 0 ; i < tagRecords.length; i++) {
                for (let j = 0 ; j < this.filterRecords.length; j++) {
                    if (tagRecords[i] == this.filterRecords[j].value) {
                        updatedTaggedList.push({selectedFieldName : this.filterRecords[j].label, recordId : this.filterRecords[j].value});
                        updatedFilterRecords.splice(j , 1);
                    }
                }
            }
            this.taggedList = updatedTaggedList;
            this.filterRecords = updatedFilterRecords;
            this.dispatchEvent(new ShowToastEvent({
                title: recordCreatedTitle,
                variant: 'success'
            }));
        })
        .catch(error => {
            genrateErrorMessage.call(this, recordCreatedError, error, 'error');
        })
    }

    handleRemoveTaggedRecord(event) {
        event.preventDefault();
        let removeItemId = event.detail.name;
        this.deleteRecord(this.tagSettingId, removeItemId, this.targetRecordId) 
        

        
    }

    /*Purpose: This Method  will delete junctionObject Records and update TaggedList and filterRecords
      @Param : String tagSettingId, String removedItemId, String targetId
      @return : Dispatch ToastMessage
    */
    deleteRecord(tagSettingId, tagRecords, targetId) {
        deleteJunctionObjectRecord({ tagId : tagSettingId, catalogId : tagRecords, targetId : targetId})
        .then(result => {
            let updatedTaggedList = this.taggedList ;
            let updatedFilterRecords = this.filterRecords;
            for (let i = 0 ; i < this.taggedList.length; i++) {
                if (tagRecords == this.taggedList[i].recordId) {
                    updatedFilterRecords.push({ label : this.taggedList[i].selectedFieldName, value : this.taggedList[i].recordId});
                    updatedTaggedList.splice(i, 1);
                }
            }
            this.taggedList = updatedTaggedList;
            this.filterRecords = updatedFilterRecords;
            this.dispatchEvent(new ShowToastEvent({
                title: result,
                variant: 'success'
            }));
        })
        .catch(error => {
            this.dispatchEvent(new ShowToastEvent({
                title: result,
                message: error.body.message,
                variant: 'error'
            }));
        })
    }

    handleSearch(event) {
        let searchText = event.target.value; 
        let updateAllRecords ;
        updateAllRecords = this.allrecords.filter((object) => {
            let flag = true;
                for (let i = 0; i < this.taggedList.length;i++) {
                    if (object.value ==  this.taggedList[i].recordId) {
                        flag = false;
                        break;
                    }
                }
                return flag;
        })
        this.filterRecords = updateAllRecords.filter((object) => {
            let flag = false;
            if (object.label && object.label.toString().toLowerCase().includes(searchText.toString().toLowerCase())) {
                flag = true;
            }
            return flag;
        })
    }
}
