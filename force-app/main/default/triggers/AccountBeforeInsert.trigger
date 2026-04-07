trigger AccountBeforeInsert on Account (before insert) {
    if (Trigger.isBefore && Trigger.isInsert) {
        
        // Create a filtered list
        List<Account> filteredAccounts = new List<Account>();
        for (Account acc : Trigger.new) {
            if (acc.Industry == 'Technology') {
                filteredAccounts.add(acc);
            }
        }
        
        // Only call the handler if there are matching records
        if (!filteredAccounts.isEmpty()) {
            DemoAccountTriggerHandler.handleBeforeInsert(filteredAccounts);
        }
    }
}
