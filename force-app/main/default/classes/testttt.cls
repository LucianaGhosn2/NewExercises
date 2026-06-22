public with sharing class OfferLogic {

    public static void assignIdentifieer(List<Offer__c> newList, Map<Id, Offer__c> oldMap){

        Set<Id> opportunityIds = new Set<Id>();

        for(Offer__c offer : newList){

            if(
                offer.Opportunity__c != null &&
                (
                    oldMap == null ||
                    oldMap.get(offer.Id).Opportunity__c != offer.Opportunity__c
                )
            ){
                opportunityIds.add(offer.Opportunity__c);
            }
        }

        if(opportunityIds.isEmpty()){
            return;
        }

        Map<Id, Opportunity> opportunityMap =
            new Map<Id, Opportunity>([
                SELECT Id, Identifier__c
                FROM Opportunity
                WHERE Id IN :opportunityIds
            ]);

        Map<Id,Integer> opportunityOfferCount = new Map<Id,Integer>();

        for(AggregateResult ar : [
            SELECT Opportunity__c oppId, COUNT(Id) total
            FROM Offer__c
            WHERE Opportunity__c IN :opportunityIds
            GROUP BY Opportunity__c
        ]){
            opportunityOfferCount.put(
                (Id)ar.get('oppId'),
                (Integer)ar.get('total')
            );
        }

        for(Offer__c offer : newList){

            if(
                offer.Opportunity__c != null &&
                (
                    oldMap == null ||
                    oldMap.get(offer.Id).Opportunity__c != offer.Opportunity__c
                )
            ){

                Opportunity opp = opportunityMap.get(offer.Opportunity__c);

                Integer counter = 0;

                if(opportunityOfferCount.containsKey(offer.Opportunity__c)){
                    counter = opportunityOfferCount.get(offer.Opportunity__c);
                }

                offer.Identifier__c =
                    opp.Identifier__c + '-' +
                    String.valueOf(counter).leftPad(3,'0');

                opportunityOfferCount.put(
                    offer.Opportunity__c,
                    counter + 1
                );
            }
        }
    }
}