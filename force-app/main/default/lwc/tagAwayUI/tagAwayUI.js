/**************************************************************************************************
 * (c) Copyright 2023 Avenoir Technologies Pvt. Ltd. All rights reserved.
* Ticket Number : US2.1.0 & US2.3.1.1
---------------------------------------------------------------------------------------------------
* Description: Lightning Web Component for parent tagging using a predefined set of tags.
---------------------------------------------------------------------------------------------------
* Version History:
* VERSION     DEVELOPER NAME      DATE          DETAIL FEATURES
* 1.0         Pooja Ahuja      25/04/2023      Initial development
* 1.1         Manish Kumar Gupta   19/05/2023     Created getTagSettings
* 1.2       Chandgiram Baghel  15/05/2023      remove showToast event
**************************************************************************************************/
import {LightningElement, api, track} from 'lwc';
import {ShowToastEvent} from 'lightning/platformShowToastEvent';
import ERROR_NAME from '@salesforce/label/c.ERROR_NAME';
import getTagSettings from '@salesforce/apex/TagSettingDomain.getTagSettings';

export default class TagAwayUI extends LightningElement {
    @api tagSettingId;
    @api targetRecordId;
    @api addTag;
    @api removeTag;
    @api recordId;
    @api objectApiName;
    @track tagSettingList;
    @track dataReceived = false;

    getTagSettings() { getTagSettings({tagSettingId: this.tagSettingId, recordId: this.recordId})
        .then(data => {
            this.tagSettingList = data;
            this.dataReceived = true;
        } )
        .catch(error =>{
            this.handleShowToastEvent(error);
        })
    }

    connectedCallback() {
        if (!this.targetRecordId) {
            this.targetRecordId = this.recordId;
            this.getTagSettings();
        }
    }
}