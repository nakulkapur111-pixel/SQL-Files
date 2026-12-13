use company; 
select * from orders;
-- clauses and functions in where: and, or, not, between, in (), not in(), is null, is not null
select * from customers
where FirstName like "A%r";

select * from customers
where FirstName like "_a%";

select * from customers
where FirstName regexp "[aeiouAEIOU]";

-- string functions : concat, concat_ws, lower, upper, trim, substring (str,starting_pos,no of char), left, right, ltrim, rtrim, replace, reverse, locate
select concat(FirstName," ",LastName) 
from customers;

select concat_ws(", ",City,State,Country,PostalCode) as Address from customers;

select substring("Taj Mahal",5,5);

select left("Taj Mahal",4);

select * from customers;

select replace(City,"o","A")
from customers;

select locate("a",city) from customers;

-- numeric - round, ceiling, floor, mod, abs, power(*)
select ceiling(7.8);
select floor(7.5);
select mod(10,2);
select abs(-10);
select power(2,3);

-- date function - now(), curdate(),current_timestamp(). curtime(), year(),month(),day(), dayname(), monthname(), dayofweek(),dayofyear(), date (YYYY-MM-DD)
select now();
select curdate();
select curtime();
select current_timestamp();
select(year(now()));
select(month(now()));
select(day(now()));
select(dayname(now()));
select(monthname(now()));
select(dayofweek(now()));
select(dayofyear(now()));
select((now()));
select date("2026-11-17");

-- important date functions - datediff, timestampdiff(unit,first date, second date), date_add(time,interval no. unit), date_sub(), last_day, date_format, extract(year from now())
select datediff(now(),"2026-10-04");
select timestampdiff(quarter,now(),"2027-10-04");

select date_add(now(),interval 10 year);
select date_sub(now(), interval 15 year);
select last_day(now());
select date_format(now(),"%D-%M-%Y");

select extract(year from now());

select dayname("2026-11-27");

select * from orders;
select year(OrderDate) from orders;

select year(concat_ws("-",
	right(OrderDate,4),
	substring_index(substring_index(OrderDate,"/",2),"/",-1),
	left(OrderDate,locate("/",OrderDate)-1))) 
    AS "Years"
from orders;

select substring_index(substring_index(OrderDate,"/",2),"/",-1) from orders;


select str_to_Date(OrderDate,"%d%m%Y")
from orders;

select * from orders;

-- Delivery of dates - Different Column, payment ID, difference of days column, least order by ascending limit, groupby of payment ID, 

concat_ws("-",
	right(OrderDate,4),
	substring_index(substring_index(OrderDate,"/",2),"/",-1),
	left(OrderDate,locate("/",OrderDate)-1))) 

select PaymentID, 
round(avg(abs(datediff(concat_ws("-",
	right(OrderDate,4),
	substring_index(substring_index(OrderDate,"/",2),"/",-1),
	left(OrderDate,locate("/",OrderDate)-1)),
    concat_ws("-",
	right(DeliveryDate,4),
	substring_index(substring_index(DeliveryDate,"/",2),"/",-1),
	left(DeliveryDate,locate("/",DeliveryDate)-1))))),2) AS "No_of_Days_to_delivery"
from orders
group by PaymentID
order by No_of_Days_to_delivery asc;

-- Type Conversions/ null handling : CAST, Convert, coalesce, nullif
select cast(100 as char);
select convert(100,char); 
select rno,Name,Roll_NO,nullif(rno,Roll_NO) from students s left join marks m
on s.Rno=m.Roll_NO;

select rno,Name,Roll_NO,coalesce(Roll_NO, rno,"N/A") as "New Roll Number" from students s left join marks m
on s.Rno=m.Roll_NO;


-- to find how much a shipper has sold (amount) per product. shiper ID, Product,  Total_order_Amount 

select s.ShipperID, product, round(avg(Total_order_amount),2) As "Average_Order_Amount"
from orders o join 
orderdetails od
on o.OrderID= od.OrderID
join 
products p on od.ProductID=p.ProductID
join 
shippers s on s.ShipperID=o.ShipperID
group by ShipperID,product
order by ShipperID asc, 3 desc;

