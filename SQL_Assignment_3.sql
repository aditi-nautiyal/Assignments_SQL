use amazon_db;
show tables;
select count(*) from tata_tb1;
select count(*) from tata_tb2;

# 1) Write a query to calculate the total records in both tables?
select
(select count(*)  from tata_tb1) as total_tb1,
(select count(*) from tata_tb2) as total_tb2;

# 2) Write a query to calculate the total unique count of customers?
select count(distinct CustomerName) total_Customer from tata_tb1;

#3 Write a query to fetch the oldest order date and latest order date?
select min(OrderDate) as OldestOrderDate, 
max(OrderDate) as LatestOrderDate
from tata_tb1;

#4 Write query to get years in table?
select distinct year(OrderDate) as OrderYear
from tata_tb1 order by OrderYear desc;

#5 Write a query to get the no. of regions and display the region names?
select count(distinct Region) as Number_of_Regions from tata_tb1;
select distinct Region as Region_Name from tata_tb1;

#SELECT DISTINCT Region, (SELECT COUNT(DISTINCT Region) FROM tata_tb1) AS Number_of_Regions
#FROM tata_tb1;

#6 Write a query to get the no. of countries and display the country names?
select count(distinct Country) as Number_of_Countries from tata_tb1;
select distinct Country as Country_Name from tata_tb1;


#7 Write a query to get the no. of states and display the state names?
select count(distinct State) as Number_of_State from tata_tb1;
select distinct State from tata_tb1;

#8 Write a query to get the no. of cities and display the city names?
select count(distinct City) as Number_of_Cities from tata_tb1;
select distinct City from tata_tb1;

#9 Write a query to calculate the total count of customers?
select Count(distinct CustomerName) as Total_Customer from tata_tb1;

#10 Write a query to calculate the total count of products?
select count(distinct ProductName) as Total_Product from tata_tb2;

#11 Write a query to calculate total sales, total profit and total order quantity?
select sum(Sales) as TotalSales,
sum(Profit) as TotalProfit, sum(OrderQuantity) as TotalOrderQty
from tata_tb2;

#12 Write a query to calculate the total sales amount for each category. 
# Display the category, total sales, and total order qty and order by total sales from highest to lowest?
select Category,sum(Sales) as TotalSales, sum(OrderQuantity) as TotalOrderQty
from tata_tb2
group by Category
order by TotalSales desc;

#13 Write a query to calculate the total profit amount for each category. 
# Display the category, total profit, and total order qty and order by total profit from highest to lowest?
select Category,sum(Profit) as TotalProfit, sum(OrderQuantity) as TotalOrderQty
from tata_tb2
group by Category
order by TotalProfit desc;

#14 Write a query to fetch the subcategories where total sales are greater than 100000?
select SubCategory, sum(Sales) as TotalSales
from tata_tb2
group by SubCategory
having sum(Sales) > 100000;

#15 Write a query to fetch the products where total profit is greater than 1000?
select ProductName, sum(Profit) as TotalProfit
from tata_tb2
group by ProductName
having sum(profit) > 1000;

#16 Write a query to get the total sales and total profit for Office Supplies category?
select Category,sum(Sales) as TotalSales, sum(Profit) as TotalProfit
from tata_tb2
group by Category
having Category = 'Office Supplies';

#17 Write a query to get the total sales and total profit for Furniture category and the Tables and Bookcases sub-categories ?
select sum(Sales) as TotalSales, sum(Profit) as TotalProfit
from tata_tb2
where Category = 'Furniture'
and Subcategory in ('Tables','Bookcases');

select Category,Subcategory,sum(Sales) as TotalSales, sum(Profit) as TotalProfit
from tata_tb2
group by Category,Subcategory
having Category = 'Furniture'
and Subcategory in ('Tables','Bookcases');

#18 Write a query to get the total sales and total profit for Technology category and the Accessories, Copiers, Phones sub-categories ?
select sum(Sales) as TotalSales, sum(Profit) as TotalProfit
from tata_tb2
where Category = 'Technology'
and Subcategory in ('Accessories', 'Copiers', 'Phones');

select Category,Subcategory,sum(Sales) as TotalSales, sum(Profit) as TotalProfit
from tata_tb2
group by Category,Subcategory
having Category = 'Technology'
and Subcategory in ('Accessories', 'Copiers', 'Phones');

#19 Write a query to get total sales and total profit by Region, Segment?
select t1.Region, t1.Segment, sum(t2.Sales) as TotalSales, sum(t2.Profit) as TotalProfit
from tata_tb1 t1 inner join tata_tb2 t2
on t1.OrderID = t2.OrderID
group by t1.Region, t1.Segment;

#20 Write a query to get total sales and total profit by Country, State and city?
select t1.Country, t1.State, t1.City, sum(t2.Sales) as TotalSales, sum(t2.Profit) as TotalProfit
from tata_tb1 t1 inner join tata_tb2 t2
on t1.OrderID = t2.OrderID
group by t1.Country, t1.State, t1.City;

#21 Write a query to get total sales and total orderqty by CustomerName sort it by totalsales from highest to lowest?
select t1.CustomerName,sum(t2.Sales) as TotalSales, sum(t2.OrderQuantity) as TotalOrderQuantity
from tata_tb1 t1 inner join tata_tb2 t2
on t1.OrderID = t2.OrderID
group by CustomerName
order by TotalSales desc;

#22 Identify the top 5 products with the highest sales (by sales amount). Show the product name, total sales, and total qty?
Select ProductName,sum(Sales) as TotalSales, sum(OrderQuantity) as TotalOrderQuantity
from tata_tb2
group by ProductName
order by sum(Sales) desc limit 5;

#23 Write a query to get total sales by City having sales greater than 2000?
select t1.City, sum(t2.Sales) as TotalSales
from tata_tb1 t1 inner join tata_tb2 t2
on t1.OrderID = t2.OrderID
group by t1.City
having sum(t2.Sales) > 2000;

#24 Write a query to get total sales by CustomerName having sales greater than 3000?
select t1.CustomerName, sum(t2.Sales) as TotalSales
from tata_tb1 t1 inner join tata_tb2 t2
on t1.OrderID = t2.OrderID
group by t1.CustomerName
having sum(t2.Sales) > 3000;

#25 Write a query to get total sales and total profit by shipmode?
select t1.ShipMode, sum(t2.Sales) as TotalSales, sum(t2.Profit) as TotalProfit
from tata_tb1 t1 inner join tata_tb2 t2
on t1.OrderID = t2.OrderID
group by t1.ShipMode;

#26 Write a query to get total sales for North and central region?
select t1.Region, sum(t2.Sales) as TotalSales
from tata_tb1 t1 inner join tata_tb2 t2
on t1.OrderID = t2.OrderID
where Region in('North','Central')
group by t1.Region;

#27 Write a query to get total sales and total profit for Italy and Spain countries?
select t1.Country, sum(t2.Sales) as TotalSales, sum(t2.Profit) as TotalProfit
from tata_tb1 t1 inner join tata_tb2 t2
on t1.OrderID = t2.OrderID
where Country in('Italy','Spain')
group by t1.Country;

#28 Write a query to get the total sales and total profit for each year?
select year(t1.OrderDate) as OrderYear, sum(t2.Sales) as TotalSales, sum(t2.Profit) as TotalProfit
from tata_tb1 t1 inner join tata_tb2 t2
on t1.OrderID = t2.OrderID
group by year(t1.OrderDate);

#29 Find the top 10 customers who spent the most across all transactions. 
# Display the customer name, total amount spent, and number of orders placed?
select t1.CustomerName, sum(t2.Sales) as TotalSales, count(distinct t1.OrderID) as TotalOrders
from tata_tb1 t1 inner join tata_tb2 t2
on t1.OrderID = t2.OrderID
group by t1.CustomerName
order by sum(Sales) desc limit 10;

#30 Write a query to find which products are most preferred by customers based on the total sales. 
#Display customer name, favorite product9 (top 3 products per each customer), and total sales on that product?# win Funct
select CustomerName, ProductName, TotalSales from (
    select t1.CustomerName,t2.ProductName,SUM(t2.Sales) as TotalSales,
	rank() over (partition by t1.CustomerName order by sum(t2.Sales) desc) as rnk
    from tata_tb1 t1 join tata_tb2 t2
	on t1.OrderID = t2.OrderID
    group by  t1.CustomerName, t2.ProductName) sub
WHERE rnk <= 3;

#31 Write a query to get 7th rank customer name based on total sales? Display customer name, sales amount and rank.
select * from (
    select t1.CustomerName,sum(t2.Sales) as TotalSales,
	rank() over (order by sum(t2.Sales) desc) as rnk
	from tata_tb1 t1 join tata_tb2 t2
	on t1.OrderID = t2.OrderID
    group by t1.CustomerName) sub
WHERE rnk = 7;

#32 Write query to get total sales and total profit between year 2011 and 2013?
select sum(t2.Sales) as TotalSales,sum(t2.Profit) AS TotalProfit
from tata_tb1 t1 join tata_tb2 t2
on t1.OrderID = t2.OrderID
where year(t1.OrderDate) between 2011 and 2013;

#33 Write a query to get total sales, total profit and total order qty by country, state, category and sub-category?
Select t1.Country,t1.State,t2.Category,t2.SubCategory,
sum(t2.Sales) AS TotalSales,sum(t2.Profit) AS TotalProfit,sum(t2.OrderQuantity) AS TotalQty
from tata_tb1 t1 join tata_tb2 t2
on t1.OrderID = t2.OrderID
group by t1.Country, t1.State, t2.Category, t2.SubCategory;

#34 Write stored procedure to get top 10 customers based on total sales
delimiter $$
create procedure GetTop10Customers()
begin
select t1.CustomerName,sum(t2.Sales) as TotalSales
from tata_tb1 t1 join tata_tb2 t2
on t1.OrderID = t2.OrderID
group by t1.CustomerName
order by sum(t2.Sales) desc limit 10;
end
$$

call GetTop10Customers();

#35 Create a virtual table (view) by using OrderID, OrderDate, CustomerName, Region, country, sales, profit and order qty?
create view sales_summary as
select t1.OrderID, t1.OrderDate, t1.CustomerName, t1.Region, t1.Country, t2.Sales, t2.Profit, t2.OrderQuantity
from tata_tb1 t1 join tata_tb2 t2
on t1.OrderID = t2.OrderID;

#36 Create a stored procedure to get region sales?
delimiter ^^
create Procedure GetRegionSales()
begin
select t1.Region, sum(t2.Sales) AS TotalSales
from tata_tb1 t1 join tata_tb2 t2
on t1.OrderID = t2.OrderID
group by t1.Region;
end
^^
call GetRegionSales();