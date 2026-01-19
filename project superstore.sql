-- presenting data
select *
from Superstorenew$

-- present the problem in profit
select [Product Name] , State , [Sub-Category] , Category
from Superstorenew$
where Profit<0 ;
-- present total profit allover the states
select state ,
round(sum(profit),0) as total_profit
from Superstorenew$
group by state 
order by total_profit desc;

-- the most product causing losses
select top 1 [Sub-Category],
sum(profit) As total_loss
from Superstorenew$
group by [Sub-Category]
Order by total_loss asc;

-- after review the losses , the tables with maximum losses
select state ,
sum(Sales) as total_sales , sum(profit) as total_profit
from Superstorenew$
WHERE [Sub-Category]= 'Tables'
group by state 
order by total_profit desc;

-- number of tables sold and profit allover the states
select state ,
count(Quantity) as total_tables , sum(profit) as total_profit
from Superstorenew$
WHERE [Sub-Category]= 'tables'
group by state 
order by total_tables desc;

-- total loss due to tables sales number of tables sold (3 tables profit >0)
select state ,
count(quantity) as total_tables , sum(profit) as total_profit
from Superstorenew$
WHERE [Sub-Category]= 'Tables'
and profit < 0
group by State
order by total_tables desc;
-- the most product loss amoung the states
select state,[Sub-Category],
sum(profit) as total_loss 
from Superstorenew$
where [Sub-Category]=(select top 1 [Sub-Category]
       from Superstorenew$
       group by [Sub-Category]
       having sum(profit) < 0
       order by sum(profit) asc)
group by state,[Sub-Category]
having sum(profit)<0
order by total_loss Asc;


-- the most profitable product
select top 1 [Sub-Category],
sum(profit) As total_profit
from Superstorenew$
group by [Sub-Category]
order by total_profit desc

-- profit per segments
select Segment,
sum(profit) as total_profit
from Superstorenew$
group by Segment

-- profit_margin
select ROUND(sum(profit)*1.0/sum(Sales),2) As Profit_Margin
from Superstorenew$
-- total sales
select Round(sum(sales),2) As total_sales
from Superstorenew$
-- total profit
select Round(sum(Profit),2) As total_profit
from Superstorenew$

-- arrangement of states according to losses
select state,
round(sum(profit),2) As total_loss
from Superstorenew$
group by State
having sum(profit) < 0
order by total_loss Asc;

-- arrangment of states according to profit
select top 10 state,
round(sum(profit),2) As total_profit
from Superstorenew$
group by State
order by total_profit desc
-- over view
select top 10 [Sub-Category],
      round(sum(profit),1) As total_profit,
      round(sum(sales),1) As total_sales,round(sum(profit)*1.0/sum(sales),2) As profit_margin,
      sum(quantity) As total_sold, round(sum(profit)/count(quantity),1) As profit_per_item
from Superstorenew$
group by [Sub-Category]
order by profit_per_item desc

select top 10 [Sub-Category],
      round(sum(profit),1) As total_profit,
      round(sum(sales),1) As total_sales,round(sum(profit)*1.0/sum(sales),2) As profit_margin,
      sum(quantity) As total_sold , round(sum(profit)/count(quantity),1) As profit_per_item
from Superstorenew$
group by [Sub-Category]
order by profit_per_item asc
---- profit for each state by selling coppiers
select state,
round(sum(profit),1) as total_profit
from Superstorenew$
where [Sub-Category]='Copiers'
group  by State
order by total_profit desc

-- loses by selling tables comparing region  
select region,
      round(sum(profit),1) As total_losses,
      count(*) as total_table_count
from Superstorenew$
where [Sub-Category]='tables'
 and profit<0
 Group by Region
 order by total_losses Asc
-- profit by selling copiers comparing region 

 select region,
      count(*) As total_tables_count,
      round(sum(profit),1) As total_profit
from Superstorenew$
where [Sub-Category]='Copiers'
 Group by Region
 order by total_profit asc





