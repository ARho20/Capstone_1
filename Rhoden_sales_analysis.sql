USE sample_sales;

SELECT * 
FROM management
WHERE SalesManager = 'See Ellefson';
-- Anaylyzing East Region, State New York, Regional Director: Ana Jilani
-- Online sales are not included because it is it's own Territory in the West Region
-- Question 4
-- The total revenue overall for sales in the assigned territory and the start date and end date for the period of time the data covers
SELECT SUM(ss.Sale_Amount) AS total_revenue,
MIN(ss.Transaction_date) AS start_date,
MAX(ss.Transaction_date) AS end_date
FROM store_sales ss
JOIN store_locations sl ON ss.Store_ID = sl.StoreId
WHERE sl.State = 'New York' ;
-- The total revenue for New York territory is 4,330,817.09 
-- The period of time the data covers is from 01/01/2022 to 12/31/2025

-- The Breakdown for the Month by Month sales revenue for New York
SELECT YEAR(ss.Transaction_Date) AS sale_year,
MONTH(ss.Transaction_Date) AS sale_month,
SUM(ss.Sale_Amount) AS monthly_revenue
FROM store_sales ss
JOIN store_locations sl
ON ss.Store_ID = sl.StoreID
WHERE sl.State = 'New York'
GROUP BY YEAR(ss.Transaction_Date), MONTH(ss.Transaction_Date)
ORDER BY sale_year, sale_month;
-- The month by month revenue is from the months from 2022-2025.
-- This breakdown shows the change overtime with sales in New York istead the main total. 

-- Comparison of total revenue for New York and the East Region
SELECT sl.State, SUM(ss.Sale_Amount) AS total_revenue
FROM store_sales ss
JOIN store_locations sl 
ON ss.Store_ID = sl.StoreID
JOIN management m
ON sl.State = m.State
WHERE m.Region = 'East'
GROUP BY sl.State
ORDER BY total_revenue DESC;
-- The comparison shows that New York has highest total revenue in the East Region with 4,330,817.09.
-- Connecticut total revenue is 2,392,222.44
