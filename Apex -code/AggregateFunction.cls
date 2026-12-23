//17.Aggregate functions  
  
public class aggregatefunctions {  
    public list<account>ac{get;set;}  
    public integer count{get;set;}  
    public decimal sum{get;set;}  
    public decimal min{get;set;}  
    public decimal max{get;set;}  
    public aggregatefunctions()  
    {  
        ac= [select id,name,AnnualRevenue from account where name=:'naveen'];  
        count=[select count() from account];  
        aggregateresult res=[select sum(AnnualRevenue)sumt,min(AnnualRevenue)mint,max(AnnualRevenue)maxt fr
om account ];  
        sum=(decimal)res.get('sumt');  
        min=(decimal)res.get('mint');  
        max=(decimal)res.get('maxt');  
          
    } 
