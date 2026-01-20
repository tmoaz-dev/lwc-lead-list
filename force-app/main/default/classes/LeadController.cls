public with sharing class LeadController {
    
    @AuraEnabled(cacheable=true)
    public static List<CRM_Lead__c> getLeads() {
        return [
            SELECT Id, First_Name__c,Name, Company__c, Email__c, Phone__c, Status__c
            FROM CRM_Lead__c
            ORDER BY CreatedDate DESC
            LIMIT 10
        ];
    }
}
