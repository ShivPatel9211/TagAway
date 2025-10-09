/***********************************************************************
* (c) Copyright 2023 Avenoir Technologies Pvt. Ltd. All rights reserved.
* Ticket Number : US2.6
------------------------------------------------------------------------
* LWC Component : Created lwc component for  TagAway error message
------------------------------------------------------------------------
* Version History:
* VERSION    DEVELOPER NAME        DATE         DETAIL FEATURES
* 1.0      Chandgiram Baghel   15/05/2023   Initial Development
***********************************************************************/

import {ShowToastEvent} from 'lightning/platformShowToastEvent';

export function genrateErrorMessage(title, error, variant) {

    error ;
    if(typeof error === 'string') {
        this.error = error;
    }
    else if (Array.isArray(error.body)) {
        this.error = error.body.map(error => error.message).join(', ');
    }
    else if (typeof error.body.message === 'string') {
        this.error = error.body.message;
    }
    if (this.error) {
        this.dispatchEvent(new ShowToastEvent({
            title : title,
            message : this.error,
            variant : variant
        }));
    }
}
