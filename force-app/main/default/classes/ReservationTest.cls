@isTest
public with sharing class ReservationTest {
    @TestSetup
    static void testData(){
        Resource_reservation__c reservation1 = new Resource_reservation__c(Reserved_Resource__c = 'Room1', Start_Date_Of_Use__c = Datetime.newInstance(2026, 6, 19, 14, 30, 0), End_Date_Of_Use__c = Datetime.newInstance(2026, 6, 19, 17, 30, 0));
        insert reservation1;
        Resource_reservation__c reservation2 = new Resource_reservation__c(Reserved_Resource__c = 'Room2', Start_Date_Of_Use__c = Datetime.newInstance(2026, 6, 19, 14, 30, 0), End_Date_Of_Use__c = Datetime.newInstance(2026, 6, 19, 17, 30, 0));
        insert reservation2;
        
    }
    @isTest
    static void insertReservationTest(){
        Resource_reservation__c reservation = new Resource_reservation__c(Reserved_Resource__c = 'Room1', Start_Date_Of_Use__c = Datetime.newInstance(2026, 6, 19, 18, 30, 0), End_Date_Of_Use__c = Datetime.newInstance(2026, 6, 19, 19, 30, 0));
        
        Test.startTest();
        insert reservation;
        Test.stopTest();
    }

    @isTest
    static void insertReservationOverlapTest(){
        Resource_reservation__c reservation= new Resource_reservation__c(Reserved_Resource__c = 'Room2', Start_Date_Of_Use__c = Datetime.newInstance(2026, 6, 19, 14, 30, 0), End_Date_Of_Use__c = Datetime.newInstance(2026, 6, 19, 17, 30, 0));
        
        Test.startTest();
        Test.stopTest();
    }

    @isTest
    static void updateReservationTest() {
        Resource_reservation__c res = [SELECT Id, Reserved_Resource__c, Start_Date_Of_Use__c, End_Date_Of_Use__c 
                                       FROM Resource_reservation__c WHERE Reserved_Resource__c = 'Room1' LIMIT 1];
        res.Start_Date_Of_Use__c = Datetime.newInstance(2026, 6, 19, 18, 30, 0);
        res.End_Date_Of_Use__c   = Datetime.newInstance(2026, 6, 19, 20, 30, 0);

        Test.startTest();
        update res; 
        Test.stopTest();
    }

    @isTest
    static void updateReservationOverlapTest() {

        Resource_reservation__c res = [SELECT Id, Reserved_Resource__c FROM Resource_reservation__c WHERE Reserved_Resource__c = 'Room2' LIMIT 1];
        res.Reserved_Resource__c = 'Room1';
        res.Start_Date_Of_Use__c = Datetime.newInstance(2026, 6, 19, 14, 30, 0);
        res.End_Date_Of_Use__c   = Datetime.newInstance(2026, 6, 19, 17, 30, 0);

        Test.startTest();
       
        Test.stopTest();
    }
} 