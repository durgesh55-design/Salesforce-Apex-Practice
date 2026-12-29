trigger LeaveRequestTrigger on Leave_Request__c (before insert) {

    for (Leave_Request__c leave : Trigger.new) {

        if (leave.Start_Date__c == null ||
            leave.End_Date__c == null) {

            leave.addError('Please enter leave dates.');
        }
        else if (leave.Start_Date__c > leave.End_Date__c) {

            leave.addError('End date must be greater than start date.');
        }
        else if (leave.Start_Date__c < Date.today()) {

            leave.addError('Past dates are not allowed.');
        }
        else {

            Integer days =
                leave.Start_Date__c.daysBetween(leave.End_Date__c) + 1;

            leave.Total_Days__c = days;

            leave.Status__c = 'Pending';
        }
    }
}
