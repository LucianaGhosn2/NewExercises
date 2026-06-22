public with sharing class Exercise4 {
    public static void AssignIdentifier(List <Offer__c> triggerNew, Map<Id,Offer__c> oldMap) {

        Set <Id> oppIds = new Set<Id>();
        List <Offer__c> offersToProcess = new List <Offer__c>();

        for(Offer__c offer : triggerNew){
            if(Offer.Opportunity__c != null){
                if(oldMap == null || offer.Opportunity__c != oldMap.get(offer.Id).Opportunity__c){
                    oppIds.add(offer.Opportunity__c);
                    offersToProcess.add(offer);
                }
            }
        }

        if(oppIds.isEmpty()){
            return;
        }
        
        Map<Id, Opportunity> oppMap = new Map<Id, Opportunity>([SELECT Id, Identifier__c,(SELECT Id FROM Offers1__r ORDER BY CreatedDate ASC)From Opportunity WHERE ID IN : oppIds]);
        Map<Id, Integer> oppCurrentCountMap = new Map<Id, Integer>();
        for(Id oppId: oppMap.keySet()){
            oppCurrentCountMap.put(oppId,oppMap.get(oppId).Offers1__r.size());
        }

    
        for(Offer__c offer : offersToProcess){
            Opportunity parentOpp = oppMap.get(offer.Opportunity__c);

            if(parentOpp != null && String.isNotBlank(parentOpp.Identifier__c)){
                Integer currentCount = oppCurrentCountMap.get(offer.Opportunity__c);
                String incrementalStr = String.valueOf(currentCount).leftPad(3,'0');
                offer.Identifier__c = parentOpp.Identifier__c + '-' + incrementalStr;
                oppCurrentCountMap.put(offer.Opportunity__c,currentCount + 1);
            }
        }
    }
}