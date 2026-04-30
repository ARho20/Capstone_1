USE sample_sales;

SELECT * 
FROM management
WHERE SalesManager = 'See Ellefson';
-- Anaylyzing East Region, State New York, Regional Director: Ana Jilani
-- Online sales are not included because it is it's own Territory in the West Region
-- Question 4
-- The total revenue overall for sales in the assigned territory and the start date and end date for the period of time the data covers
SELECT SUM(ss.Sale_Amount) AS TotalSale,
MIN(ss.Transaction_date) AS StartDate,
MAX(ss.Transaction_date) AS EndDate
FROM store_sales ss
JOIN store_locations sl ON ss.Store_ID = sl.StoreId
WHERE sl.State = 'New York' ;
-- The total revenue for New York territory is 4,330,817.09 
-- The period of time the data covers is from 01/01/2022 to 12/31/2025

-- The Breakdown for the Month by Month sales revenue for New York
SELECT YEAR(ss.Transaction_Date) AS SaleYear,
MONTH(ss.Transaction_Date) AS SaleMonth,
SUM(ss.Sale_Amount) AS totalSale
FROM store_sales ss
JOIN store_locations sl ON ss.Store_ID = sl.StoreID
WHERE sl.State = 'New York'
GROUP BY YEAR(ss.Transaction_Date), MONTH(ss.Transaction_Date)
ORDER BY SaleYear, SaleMonth;
-- The month by month revenue is from the months from 2022-2025.
-- This breakdown shows the change overtime with sales in New York istead the main total. 

-- Comparison of total revenue for New York and the East Region
SELECT sl.State, SUM(ss.Sale_Amount) AS totalSales
FROM store_sales ss
JOIN store_locations sl ON ss.Store_ID = sl.StoreID
JOIN management m ON sl.State = m.State
WHERE m.Region = 'East'
GROUP BY sl.State
ORDER BY totalSales DESC;
-- The comparison shows that New York has highest total sales in the East Region with 4,330,817.09.
-- Connecticut total sales is 2,392,222.44

-- The Number of transactions per month and the average transaction size by product for New York
SELECT YEAR (ss.Transaction_Date) AS year,
MONTH (ss.Transaction_Date) AS month, 
ic.Category AS productCategory,
COUNT(*) AS numberOfTransactions,
AVG(ss.Sale_Amount) AS averageTransactionSize
FROM store_sales ss
JOIN store_locations sl ON ss.Store_ID = sl.StoreId
JOIN products p ON ss.Prod_Num = p.ProdNum
JOIN inventory_categories ic ON p.Categoryid = ic.Categoryid
WHERE sl.State = 'New York'
GROUP BY year, month, ic.Category
ORDER BY year, month;
-- This query shows the breakdown of New York sales by year, month, and product category.
-- It shows the number of transactions and the size amount of transactions.

-- Ranking of sales performance for each store in New York
SELECT sl.StoreLocation AS storeName,
SUM(ss.Sale_Amount) AS totalSales
FROM store_sales ss
JOIN store_locations sl ON ss. Store_ID = sl.StoreId
WHERE sl.State = 'New York'
GROUP BY sl.StoreLocation
ORDER BY totalSales DESC; 
-- The rankings show that the New York store location has the highest total sales of $621,565.02
-- The lowest ranking store locations are the Queens store location with total sales of $288,553.14 
-- and second lowest ranking is Oswego with $302,862.71.

-- Recommendation on where to focus sales attention in the next quarter
-- Due to the inofrmation gathered I believe its best to focus attention on the lowest ranking stores in the next quarter.
-- Work on store performance could boost territory sales, working on promoting the highest selling products,
-- as well as focusing on promotion and campaigns during months where sales are slow.



