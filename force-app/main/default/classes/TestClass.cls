@isTest
private class TestClass {

    @testSetup
    static void setup() {
        Account newtestAcc = new Account(Name = 'New Test Account');
        insert newtestAcc;
    }

    @isTest
    static void testContactCount() { 
        Account newtestAcc = [SELECT Id FROM Account LIMIT 1];
        
        List<Contact> contacts = new List<Contact>();
        contacts.add(new Contact(LastName = 'Ghosn', AccountId = newtestAcc.Id)); 
        contacts.add(new Contact(FirstName = 'Luciana', LastName = 'Smith', AccountId = newtestAcc.Id)); 
        contacts.add(new Contact(FirstName = 'Tatiana', LastName = 'Smith', AccountId = newtestAcc.Id));

        
        Test.startTest();
        insert contacts;
        Test.stopTest();
        
        Account updatedAcc = [SELECT CounterFistLastName__c FROM Account WHERE Id = :newtestAcc.Id];
        System.assertEquals(3, updatedAcc.CounterFistLastName__c);
    }

    @isTest
    static void testContactUpdate() {
        Account newtestAcc = [SELECT Id FROM Account LIMIT 1];
        
        Contact newcon = new Contact(FirstName = 'Melissa', LastName = 'Ghosn', AccountId = newtestAcc.Id);
        insert newcon;
        
        newcon.LastName = 'Smith';
        
        Test.startTest();
        update newcon;
        Test.stopTest();

        Account updatedAcc = [SELECT CounterFistLastName__c FROM Account WHERE Id = :newtestAcc.Id];
        System.assertEquals(1, updatedAcc.CounterFistLastName__c);
    }
}

//Create a junction object called competitor that links an opportunity to an account or a quote to an account
// rules to follow : 1-an accoount can only exist once on each Opportunity or Quote. 2-When a competitor Account is added to a Quote, and the same account to the Opportunity if it doesnt already exist

