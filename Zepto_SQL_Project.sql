-- SELECT * FROM zeptodb.zepto_v2;

-- data exploration
-- select count(*) from zepto_v2;

-- count of rows
-- SELECT COUNT(*) FROM zepto_v2

-- Sample data
-- SELECT * FROM zepto_v2
-- LIMIT 10;

-- Null Values
-- SELECT COUNT(*)
-- FROM zepto_v2
-- WHERE name IS NULL
--    OR category IS NULL
--    OR mrp IS NULL
--    OR discountPercent IS NULL
--    OR availableQuantity IS NULL
--    OR discountedSellingPrice IS NULL
--    OR weightInGms IS NULL
--    OR outOfStock IS NULL
--    OR quantity IS NULL;

-- Differnt Catogory
-- SELECT DISTINCT Category
-- FROM zepto_v2
-- ORDER BY Category;

-- Product in Stock vs Out of Stock

-- SELECT OutofStock, COUNT(*)
-- FROM zepto_v2
-- GROUP BY OutofStock;

-- SELECT * FROM zepto_v2;

-- Product Names is present in multiple Times

-- SELECT name,COUNT(*) AS "Number of SKUs"
-- FROM zepto_v2
-- GROUP BY name
-- HAVING COUNT(*) > 1
-- ORDER BY COUNT(*) DESC;

-- Data Cleaning
-- Product With Price =0

-- SELECT * FROM zepto_v2
-- WHERE mrp = 0 OR discountedSellingPrice=0;

-- DELETE FROM zepto_v2
-- WHERE mrp =0;

-- Convert Paise to Rupees

-- UPDATE zepto_v2
-- SET mrp= mrp /100.0,
-- discountedSellingPrice=discountedSellingPrice /100.0; 

-- SELECT name,discountedSellingPrice From zepto_v2


-- Q1. Find the top 10 best-value products based on the discount percentage.

-- SELECT DISTINCT name, mrp, DiscountPercent
-- FROM zepto_v2
-- ORDER BY DiscountPercent DESC
-- LIMIT 10;

-- Q2. Calculate estimated revenue for each category.
 
 -- SELECT Category,
--  SUM(discountedSellingPrice * availableQuantity) AS Total_revenue
--  FROM zepto_v2
--  GROUP BY Category
--  ORDER BY Total_revenue;

-- Q3. Find all products where MRP is greater than ₹500 and discount is less than 10%.

-- SELECT DISTINCT name, mrp, discountpercent
-- FROM zepto_v2 
-- WHERE mrp > 500 AND discountpercent <10
-- ORDER BY mrp DESC, discountpercent DESC;

-- Q4. Identify the top 5 categories offering the highest average discount percentage

-- SELECT category,
--        ROUND(AVG(discountPercent), 2) AS avg_discount
-- FROM zepto_v2
-- GROUP BY category
-- ORDER BY avg_discount DESC
-- LIMIT 5;

-- Q5. Find the price per gram for products above 100g and sort by best value.

-- SELECT DISTINCT
--        name,
--        weightInGms,
--        discountedSellingPrice,
--        ROUND(discountedSellingPrice / weightInGms, 2) AS Price_per_gms
-- FROM zepto_v2
-- WHERE weightInGms > 100
-- ORDER BY Price_per_gms ASC;

-- Q6. Group the products into categories like Low, Medium, Bulk.

SELECT DISTINCT
       name,
       weightInGms,
       CASE
           WHEN weightInGms < 1000 THEN 'Low'
           WHEN weightInGms < 5000 THEN 'Medium'
           ELSE 'Bulk'
       END AS weight_category
FROM zepto_v2;
