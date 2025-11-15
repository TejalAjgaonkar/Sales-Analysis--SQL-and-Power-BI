select * from sales;

--total sales
select round(sum(Sales),2) as Total_sales from sales;

-- total customers
select count(distinct Customer_ID) as Total_customer from sales;

--total orders
select count(distinct Order_ID) as Total_orders from sales;

-- count product per category
select Category,count( Product_ID) AS total_product_per_category 
from sales
group by Category ;

--sales by category
SELECT 
    Category,
    SUM(Sales) AS totalsale_per_category
FROM sales
GROUP BY Category
ORDER BY totalsale_per_category DESC;

--sale by state
SELECT 
    State,
    round(SUM(Sales),2) AS sale_per_state
FROM sales
GROUP BY State
ORDER BY sale_per_state DESC;

--top 10 customer
SELECT TOP 10 
    Customer_Name,
    SUM(Sales) AS sale_per_customer
FROM sales
GROUP BY Customer_Name
ORDER BY sale_per_customer DESC;

--yeartoyear growth
SELECT YEAR(Order_Date) AS Order_Year, SUM(Sales) AS year_to_year
FROM sales
GROUP BY YEAR(Order_Date)
ORDER BY Order_Year;

--customer growth over year
SELECT 
    YEAR(Order_Date) AS Year,
    COUNT(DISTINCT Customer_ID) AS UniqueCustomers
FROM sales
GROUP BY YEAR(Order_Date)
ORDER BY Year;
