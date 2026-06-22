trigger CompetitorTrigger on Competitor__C (before insert, after insert, before update, after update, before delete, after delete, after undelete) {
    new CompetitorTriggerHandler().run();
}
