use amazon_db;
show tables;
select count(*) from ele_store1_tb;
select * from ele_store1_tb limit 2;

# 1) Total number of orders placed
select count(distinct OrderID) AS TotalOrders
from ele_Store1_tb;

# 2) Unique channels present and how many are there
select Channel, count(*) as countperchannel
from ele_Store1_tb
group by Channel;

#3 How many cities are there?
select count(distinct City) TotalCities from ele_store1_tb;

#4 Query the total cities count by Country
select Country, count(distinct City) TotalCity 
from ele_store1_tb
group by Country;

#5 How many products are there?
select count(distinct ProductName) TotalProducts
from ele_store1_tb;

#6 Query the total sales and total profit?
select sum(Sales) TotalSales, sum(Profit) TotalProfit
from ele_store1_tb;

#7 Query the total sales by region and country?
select Region, Country, sum(Sales) Total_Sales_Per_Region_Country
from ele_store1_tb
group by Region, Country;

#8 Query the total order qty by promotion name?
select PromotionName,sum(OrderQty) TotalOrderQty 
from ele_store1_tb
group by PromotionName;

#9 How much the total sales happened in Asia region?
select sum(Sales) Total_Sales
from ele_store1_tb
where Region = 'Asia';

#10 How much profit got in Asia region and India?
select sum(Profit) TotalProfit
from ele_store1_tb
where Region = 'Asia' And Country = 'India';


#select OrderQty from ele_store1_tb where ProductName='Contoso SLR Camera M143 Grey';
#11 Query the total order qty by Manufacturer and Product Name?
select Manufacturer, ProductName, sum(OrderQty)
from ele_store1_tb
group by Manufacturer, ProductName;

# 12 Query the total order quantity greater than 27 by city?
select City, sum(OrderQty) TotalOrderQty
from ele_store1_tb
group by City
having sum(OrderQty) > 27;

#13 How much total sales happened in China and Beijing?
select sum(sales) TotalSales
from ele_store1_tb
where City = 'Beijing' and Country = 'China';

#14 How much total sales happened in Asian Holiday Promotion?
select sum(sales) TotalSales
from ele_store1_tb
where PromotionName = 'Asian Holiday Promotion';

#15 How much total profit value by Contoso, Ltd Manufacturer?
select sum(Profit) Total_Profit
from  ele_store1_tb
where Manufacturer = 'Contoso, Ltd';

#16 Query the total sales and total order qty by productcategory?
select ProductCategory, sum(Sales) TotalSales, sum(OrderQty) TotalOrderQty
from ele_store1_tb
group by ProductCategory;

#17 Query the total sales value in between 1057 and 26700 by Region?
select Region, sum(Sales) TotalSales
from ele_store1_tb
group by Region
having sum(Sales) between 1057 and 26700;

#18 How many orders placed in Pittsfield city?
select count(distinct OrderID) TotalOrder
from ele_store1_tb
where City='Pittsfield';

#19 Query the total sales and total profit by region, country and city?
select Region, Country, City, sum(Sales) TotalSales, sum(Profit) TotalProfit
from ele_store1_tb
group by Region, Country, City;

#20 Query the total unit cost and total price by productcategory, productsubcategory and Manufacturer?
select ProductCategory, ProductSubCategory, Manufacturer, sum(UnitCost) TotalUnitCost, sum(Price) TotalPrice
from ele_store1_tb
group by ProductCategory, ProductSubCategory, Manufacturer;

