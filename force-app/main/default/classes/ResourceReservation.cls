public with sharing class ResourceReservation {

public static void checkResourceAvailability(List<Resource_reservation__c> triggerNew , Map<Id,Resource_reservation__c> oldMap) {

    Set<String> resources = new Set<String>();
   
    Datetime minDate;
    DateTime maxDate; 

    for (Resource_reservation__c reservation : triggerNew) {
        
        //If the old map is null or the EndDate has been changed or the StartDate has been changed or Resources have been changed 
        if( (oldMap == null || oldMap.get(reservation.Id).Reserved_resource__c != reservation.Reserved_resource__c 
            || oldMap.get(reservation.Id).End_date_of_use__c != reservation.End_date_of_use__c 
            || oldMap.get(reservation.Id).Start_date_of_use__c != reservation.Start_date_of_use__c)  )   { 
             
            resources.add(reservation.Reserved_resource__c);
          

            if(minDate == null || minDate > reservation.End_date_of_use__c ) {
               minDate = reservation.Start_date_of_use__c ; 
            } 

            if(maxDate == null || maxDate <  reservation.Start_date_of_use__c ) { 
               maxDate = reservation.End_date_of_use__c ; 
            } 
        } 
    }
    
    if(resources.isEmpty()){
        return;   
    }

    List<Resource_reservation__c> oldReservations = [ 
        SELECT Reserved_resource__c, End_date_of_use__c, Start_date_of_use__c FROM Resource_reservation__c WHERE Reserved_resource__c IN :resources
        AND Start_date_of_use__c <= :maxDate AND End_date_of_use__c >= :minDate 
    ];

    for(Resource_reservation__c reserving : triggerNew){
        for(Resource_reservation__c reserve : oldReservations){
            if(reserving.Reserved_resource__c == reserve.Reserved_resource__c){
                if(reserving.Start_date_of_use__c <= reserve.End_date_of_use__c && reserving.End_date_of_use__c >= reserve.Start_date_of_use__c){
                    reserving.addError('this resource is already reserved');
                }
            }
        }
    }
}                                     
}