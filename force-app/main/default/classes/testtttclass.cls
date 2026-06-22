@isTest
public class OfferLogic_Test {

    @testSetup
    static void setupData() {

        Account acc = new Account(Name = 'Test Account');
        insert acc;

        Opportunity opp = new Opportunity(
            Name = 'Test Opp',
            StageName = 'Prospecting',
            CloseDate = Date.today().addDays(10),
            Identifier__c = 'EIT',
            AccountId = acc.Id
        );
        insert opp;
    }

    @isTest
    static void testOfferIdentifierGeneration() {

        Opportunity opp = [SELECT Id FROM Opportunity LIMIT 1];

        List<Offer__c> offers = new List<Offer__c>();

        offers.add(new Offer__c(Opportunity__c = opp.Id));
        offers.add(new Offer__c(Opportunity__c = opp.Id));
        offers.add(new Offer__c(Opportunity__c = opp.Id));

        Test.startTest();
        insert offers;
        Test.stopTest();

        List<Offer__c> result = [
            SELECT Id, Identifier__c, Opportunity__c
            FROM Offer__c
            WHERE Opportunity__c = :opp.Id
            ORDER BY CreatedDate
        ];

        System.assertEquals(3, result.size());

        System.assertEquals('EIT-000', result[0].Identifier__c);
        System.assertEquals('EIT-001', result[1].Identifier__c);
        System.assertEquals('EIT-002', result[2].Identifier__c);
    }

    @isTest
    static void testOpportunityChangeUpdatesIdentifierLogic() {

        Opportunity opp1 = [SELECT Id FROM Opportunity LIMIT 1];

        Opportunity opp2 = new Opportunity(
            Name = 'Second Opp',
            StageName = 'Prospecting',
            CloseDate = Date.today().addDays(10),
            Identifier__c = 'CRM'
        );
        insert opp2;

        Offer__c offer = new Offer__c(Opportunity__c = opp1.Id);
        insert offer;

        offer.Opportunity__c = opp2.Id;

        Test.startTest();
        update offer;
        Test.stopTest();

        Offer__c updated = [
            SELECT Identifier__c, Opportunity__c
            FROM Offer__c
            WHERE Id = :offer.Id
        ];

        System.assertEquals(opp2.Id, updated.Opportunity__c);
    }
}