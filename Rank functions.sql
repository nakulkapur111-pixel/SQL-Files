-- top selling city country wise 
use company;
show tables;
select * from products;
select count(*) from customers;
select * from orders;

select Country, City, sum(Total_order_amount) as "TOA"
from customers c join orders o 
on c.CustomerID=o.CustomerID
group by Country, city 
order by Country asc, TOA desc;

-- windows functions
-- rank function - row_number, rank, dense rank, ntile, PERCENT_RANK [0-1%]
-- row_number: unique ranks, rank- skips ranks after similar ranks are provided, dense rank- includes repitiation of rank, ntile- bucketing

select Country, FirstName, Total_order_Amount, row_number() over(partition by country order by FirstName desc) as RNK
from customers c join orders o 
on c.CustomerID=o.CustomerID;

select Country, FirstName, Total_order_Amount, rank() over(partition by country order by FirstName desc) as RNK
from customers c join orders o 
on c.CustomerID=o.CustomerID;

select Country, FirstName, Total_order_Amount, dense_rank() over(partition by country order by FirstName desc) as RNK
from customers c join orders o 
on c.CustomerID=o.CustomerID;

select *, ntile(5) over(order by CustomerID) as bucket, row_number() over(order by CustomerID) as RNK
from customers
where RNK>100 and RNK<200; 

select Country, FirstName, Total_order_Amount,round(PERCENT_rank() over(partition by country order by Total_order_amount desc),5) as RNK
from customers c join orders o 
on c.CustomerID=o.CustomerID;

-- CTE - Common table Expression used to store a temp. result of a query. 
with cte as (
select Country, City, sum(Total_order_amount) as "TOA"
from customers c join orders o 
on c.CustomerID=o.CustomerID
group by Country, city ),
cte2 as
(SELECT *, dense_Rank() over(partition by country order by TOA desc) as RNK
FROM CTE)
select * from CTE2 
where RNK<6;

-- top 3 selling products with respect to each brand. 

select * from orderdetails;
select * from orders; 
select * from products;

with cte as (
select Brand, Product, sum(Quantity) as Total_Qty from 
orders o join orderdetails od
on o.OrderID=od.OrderID
join products p 
on od.ProductID=p.ProductID
group by Brand, Product),
cte2 as 
(select *,dense_rank() over(partition by Brand order by Total_Qty desc) as RNK from CTE)
select brand, product, total_Qty from cte2
where rnk<4 order by brand, rnk;