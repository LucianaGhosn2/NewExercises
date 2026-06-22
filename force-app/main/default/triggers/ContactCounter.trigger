trigger ContactCounter on Contact (before insert, after insert, before update, after update, before delete, after delete, after undelete) {
new ContactCounterTriggerHandler().run();
}