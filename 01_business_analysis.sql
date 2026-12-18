-- Q1: Yearly Revenue, Order Volume & Average Order Value (AOV)

SELECT
YEAR(Order_Date) AS Year,
COUNT(DISTINCT Order_ID) AS Total_Orders,
ROUND(SUM(Sales),2) AS Revenue,
ROUND(SUM(Sales)/COUNT(DISTINCT Order_ID),2) AS AOV

FROM superstore_orders
GROUP BY YEAR(Order_Date);

-- Q2: Regional & Category Revenue Breakdown (With % Share of Total Sales)

SELECT 
Region,
Category,
ROUND(SUM(Sales),2) AS Revenue,
ROUND(SUM(Sales)/(SELECT SUM(Sales) FROM superstore_orders) * 100,1) AS pct_Revenue
FROM superstore_orders
GROUP BY Region ,Category
ORDER BY Region, Revenue DESC;

-- Q3: Shipping Turnaround Performance by Ship Mode (Operations KPI)

SELECT 
Ship_Mode,
COUNT(DISTINCT Order_ID) AS Total_Orders,
AVG(DATEDIFF(DAY,Order_Date, Ship_Date)) AS avg_delivery_days,
MAX(DATEDIFF(DAY,Order_Date, Ship_Date)) AS max_delivery_days
FROM superstore_orders
GROUP BY Ship_Mode
ORDER BY avg_delivery_days;

-- Q4: Month-over-Month (MoM) Revenue Growth Using CTE + LAG()
WITH monthly_Revenue AS (
SELECT 
YEAR(Order_Date) AS Year,
MONTH(Order_Date) AS Month,
ROUND(SUM(Sales),2) as Total_Sales
FROM superstore_orders
GROUP BY YEAR(Order_Date), MONTH(Order_Date)
)
SELECT 
Year,
Month,
Total_Sales,
ROUND(LAG(Total_Sales,1) OVER(ORDER BY Year, Month),2) AS prev_Month_Sales,
ROUND((Total_Sales - LAG(Total_Sales,1) OVER(ORDER BY Year, Month))/ COALESCE(LAG(Total_Sales,1) OVER(ORDER BY Year,Month),0)*100 ,1) AS MoM_Change
FROM monthly_Revenue;


-- Q5: Top 5 Sub-Categories by Revenue in Each Region (Using DENSE_RANK)
SELECT
*
FROM(
	SELECT 
	Region,
	Sub_Category,
	ROUND(SUM(Sales),2) AS Total_Sales,
	DENSE_RANK() OVER(PARTITION BY Region ORDER BY SUM(Sales) DESC) as Revenue_Rank
	FROM superstore_orders
	GROUP BY Region, Sub_Category)t 
WHERE Revenue_Rank <=5

