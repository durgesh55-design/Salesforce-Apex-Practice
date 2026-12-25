public class OpportunityDemo
{
	//If an Opportunity is Closed Won, update Account Type = Customer. ✔️
	public static void AfterInsert(List<Opportunity>NewList , map<Id , Opportunity>OldMap)
    {
        Set<Id>OppId = new Set<Id>();
        for(Opportunity opp : NewList)
        {
            Opportunity OldOpp = OldMap.get(opp.Id);
            
			if(OldOpp.StageName != opp.StageName && opp.StageName=='Closed Won')
            {
                OppId.add(opp.AccountId);
            }
        }
        List<Account>acclist = [SELECT Id FROM Account WHERE id IN : OppId];
        
        for(Account acc : acclist)
        {
            acc.Type='Customer';
        }
        Update acclist;
    }

}
