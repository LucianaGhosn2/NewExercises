trigger CourseDeliveryTrigger on Course_Delivery__c (before insert, before update) {
    
    // Simply hand off execution to our Handler class method!
    CourseDeliveryTriggerHandler.preventInvalidCourseDeliveries(Trigger.new, Trigger.oldMap);
    
}