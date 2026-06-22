trigger ResourceReservationTrigger on Resource_reservation__c (before insert, after insert, before update, after update, before delete, after delete, after undelete) {

    new ResourceReservationTriggerHandler().run();
}


