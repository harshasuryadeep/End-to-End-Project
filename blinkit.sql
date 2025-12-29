Create database blinkitdb;
use blinkitdb;
CREATE TABLE categories (
    item_fat_content        VARCHAR(50),
    item_identifier         VARCHAR(50),
    item_type               VARCHAR(50),
    outlet_establishment_year INT,
    outlet_identifier       VARCHAR(50),
    outlet_location_type    VARCHAR(50),
    outlet_size             VARCHAR(50),
    outlet_type             VARCHAR(50),
    item_visibility         float,
    item_weight             float Null,
    total_sales             float,
    rating                  float  );



select * from categories;
select count(*) from categories;
-- Actual project start first cleaning the data and standardizing the values

Update categories
set item_fat_content=
case 
when item_fat_content in('LF','low fat') then 'Low Fat'
when item_fat_content = 'reg' then 'Regular'
else item_fat_content
end;
-- to check if rows are really changed or not
select distinct(item_fat_content) from categories;
-- KPIS 
-- 1.total sales
select cast(sum(total_sales)/1000000.0 as decimal(10,2)) as
total_sales_million
from categories;

-- 2 average sales
select cast(avg(total_sales) AS signed ) as avg_sales
from categories;

-- 3 no.of.items
select count(*) as no_of_orders
from categories;

-- 4 avg rating
select cast(avg(rating) as decimal(10,1)) as avg_rating
from categories;


-- B Total sales by fat content
SELECT Item_Fat_Content, CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales
FROM categories
GROUP BY Item_Fat_Content;


-- C.total sales by item type 
SELECT Item_Type, CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales
FROM categories
GROUP BY Item_Type
ORDER BY Total_Sales DESC;

-- D.Fat content by outlet for total sales
SELECT  
    Outlet_Location_Type,
    ROUND(IFNULL(SUM(CASE WHEN Item_Fat_Content = 'Low Fat' THEN Total_Sales END), 0), 2) AS `Low Fat`,
    ROUND(IFNULL(SUM(CASE WHEN Item_Fat_Content = 'Regular' THEN Total_Sales END), 0), 2) AS `Regular`
FROM categories
GROUP BY Outlet_Location_Type
ORDER BY Outlet_Location_Type;

-- E.total sales by outlet establishment
SELECT Outlet_Establishment_Year, CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales
FROM categories
GROUP BY Outlet_Establishment_Year
ORDER BY Outlet_Establishment_Year;

-- F. Percentage of Sales by Outlet Size
SELECT 
    Outlet_Size, 
    CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales,
    CAST((SUM(Total_Sales) * 100.0 / SUM(SUM(Total_Sales)) OVER()) AS DECIMAL(10,2)) AS Sales_Percentage
FROM categories
GROUP BY Outlet_Size
ORDER BY Total_Sales DESC;

-- G.Sales by outlet location
SELECT Outlet_Location_Type, CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales
FROM categories
GROUP BY Outlet_Location_Type
ORDER BY Total_Sales DESC;

-- H. All metrics by outlet type
SELECT Outlet_Type, 
CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales,
		CAST(AVG(Total_Sales) AS DECIMAL(10,0)) AS Avg_Sales,
		COUNT(*) AS No_Of_Items,
		CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating,
		CAST(AVG(Item_Visibility) AS DECIMAL(10,2)) AS Item_Visibility
FROM categories
GROUP BY Outlet_Type
ORDER BY Total_Sales DESC



