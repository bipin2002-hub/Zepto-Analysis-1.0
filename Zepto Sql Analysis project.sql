                            --- Zepto Analysis ---

create Database zepto;
use zepto;
 --                           --- Data Exploration ---
--  Count Rows 
 select count(*) from zepto_v1;
 
 --  change the table name and column name
 ALTER TABLE zepto_v1 RENAME TO zepto;
 
ALTER TABLE zepto
RENAME COLUMN ï»¿Category TO category;

 --  Sample Data
 select * from zepto   limit 10 ;
     
  --    # Null  values
 SELECT * FROM zepto
WHERE name IS NULL
   OR category IS NULL
   OR mrp IS NULL
   OR discountPercent IS NULL
   OR availableQuantity IS NULL
   OR discountedSellingPrice IS NULL
   OR weightInGms IS NULL
   OR outOfStock IS NULL
   OR quantity IS NULL;  # so there is no any null values,
   
--  different Product Categories
   select distinct category from zepto 
   order by category;
   
-- product in  stock  Vs out of stock
select outofstock ,count(name) as count_stock from zepto 
group by outofstock ;
# where 3275 products (False mean in stock) available in stock and 453 products (True mean out of stock) not avalable in stock.

--  product name present multiple times
select name,count(name) as Number_of_times_present
from zepto
group  by  name 
having count(name)>1
order by count(name) desc;

                           -- data Cleaning 
-- select with price = 0.
select * from zepto 
where mrp =0 or discountedsellingprice=0;
--   category of Home & Cleaning ,the Cherry Blossom Liquid Shoe Polish Neutral mrp=0 and discounted selling price also 0.

-- lets delete this above row
SET SQL_SAFE_UPDATES = 0;
DELETE FROM zepto WHERE mrp = 0 OR discountedSellingPrice = 0;

--  convert paise to  rupees
update zepto 
set mrp =mrp/100.0,
discountedsellingprice =discountedsellingprice/100.0;

select * from zepto;

                                 --  Business Insight Questions  --
--  1. Find the top 10 best - value products based on the  dicounted percentage.
SELECT DISTINCT name, mrp, discountPercent
FROM zepto 
ORDER BY discountPercent DESC
LIMIT 10;
-- ""Dukes Waffy Chocolate Wafers mrp =45	discount percentage 51%
-- Dukes Waffy Orange Wafers	,45	,51
-- Dukes Waffy Strawberry Wafers,	45	51
-- Ceres Foods Fish Mustard Instant Liquid Masala	,220	,50
-- Ceres Foods Laal Maas Instant Liquid Masala	,220	,50
-- Ceres Foods Nalli Nihari Instant Liquid Masala	,220	,50
-- Chef's Basket Durum Wheat Elbow Pasta	,160	,50
-- Chef's Basket Durum Wheat Fusilli Pasta	,160	,50
-- Chef's Basket Durum Wheat Penne Pasta	,160,	50
-- Dukes Waffy Chocolate Wafer Rolls 	,150	,50""

-- 2. what are the product with high MRP  but out of stock?
select  name,Mrp from zepto 
where outofstock= True and mrp> 300
order by mrp desc;

-- 3. calculate Estilmated Revenue for each category
select category ,sum(availableQuantity*discountedsellingprice) as Total_Revanue from zepto 
group by category
 order by total_revanue;
-- Fruits & Vegetables > Total_Revanue 	10846
-- Meats, Fish & Eggs >Total_Revanue 	20693
-- Biscuits > Total_Revanue 	25019
-- Dairy, Bread & Batter >Total_Revanue 	55051
-- Beverages > Total_Revanue 	55051
-- Health & Hygiene > Total_Revanue 	64180
-- Home & Cleaning > Total_Revanue 	122661
-- Packaged Food > Total_Revanue 	224385
-- Ice Cream & Desserts	> Total_Revanue 224385
-- Chocolates & Candies	> Total_Revanue 224385
-- Personal Care > Total_Revanue 	270849
-- Paan Corner> Total_Revanue 	270849
-- Cooking Essentials> Total_Revanue 	337131
-- Munchies	> Total_Revanue 37131

select * from zepto;
-- 4. find all  product where MRP is greater than 500 and discount is less then 10%.

SELECT name AS product, 
       mrp AS MRP, 
       discountPercent AS discount_percentage
FROM zepto 
WHERE mrp > 500 
  AND discountPercent < 10
ORDER BY mrp DESC;


-- 5. Identify the top 5 categories offering the highest average discount percentage.
SELECT category, 
       ROUND(AVG(discountPercent), 2) AS avg_discount_percentage
FROM zepto
GROUP BY category
ORDER BY avg_discount_percentage DESC
limit 5;
-- Fruits & Vegetables	> average discount 15.46%
-- Meats, Fish & Eggs>average discount	11.03%
-- Packaged Food>average discount	8.32%
-- Ice Cream & Desserts> average discount 8.32%
-- Chocolates & Candies	>average discount 8.32%

select * from zepto;

-- 6. find the price per gram for products above 100g and sort by best value.
SELECT DISTINCT name, 
       weightInGms AS weightInGram,
       discountedSellingPrice,
       ROUND(discountedSellingPrice / weightInGms, 2) AS price_per_gram
FROM zepto 
WHERE weightInGms >= 100
ORDER BY price_per_gram ASC;

-- 7. group the products into categories like Low,Mediem,Bulk.
SELECT DISTINCT name, 
       weightInGms AS weightInGram,
       CASE 
         WHEN weightInGms < 1000 THEN 'Low'
         WHEN weightInGms < 5000 THEN 'Medium'
         ELSE 'Bulk'
       END AS weight_category
FROM zepto;

-- 8.To count products in each weight category (Low, Medium, Bulk) .
SELECT 
    CASE 
        WHEN weightInGms < 1000 THEN 'Low'
        WHEN weightInGms < 5000 THEN 'Medium'
        ELSE 'Bulk'
    END AS weight_category,
    COUNT(*) AS product_count
FROM zepto
GROUP BY 
    CASE 
        WHEN weightInGms < 1000 THEN 'Low'
        WHEN weightInGms < 5000 THEN 'Medium'
        ELSE 'Bulk'
    END
ORDER BY product_count DESC;

-- 9.To count products in each product category (Low, Medium, Bulk) 
SELECT 
    category,
    CASE 
        WHEN weightInGms < 1000 THEN 'Low'
        WHEN weightInGms < 5000 THEN 'Medium'
        ELSE 'Bulk'
    END AS weight_category,
    COUNT(*) AS product_count
FROM zepto
GROUP BY category, 
         CASE 
             WHEN weightInGms < 1000 THEN 'Low'
             WHEN weightInGms < 5000 THEN 'Medium'
             ELSE 'Bulk'
         END
ORDER BY category, product_count DESC;

-- 10. what is the total inventory weight per category
SELECT category,
       SUM(weightInGms * availableQuantity) AS total_weight
FROM zepto
GROUP BY category
ORDER BY total_weight DESC;
                                                               --- happy  Learning----

