trigger AccountBeforeInsert on Account (before insert) {
    if (Trigger.isBefore && Trigger.isInsert) {
        
        // Modify the data in Trigger.new before passing it to the handler
        for (Account acc : Trigger.new) {
            if (String.isBlank(acc.Description)) {
                acc.Description = 'Default description applied by Trigger';
            }
        }
        
        // The handler now receives Accounts with modified descriptions
        DemoAccountTriggerHandler.handleBeforeInsert(Trigger.new);
    }
}
