#Retail Sales & Operations MIS Tracker (SQL Server & Excel)
![Executive MIS Dashboard](dashboard_preview.png)

Project Overview

An end-to-end Management Information Systems (MIS) and business reporting project analyzing 9,800 retail sales transactions across 4,922 unique orders (2015–2018). The project simulates a real-world weekly operations and commercial review—moving from raw data ingestion and quality auditing in Microsoft SQL Server (T-SQL) to an executive KPI dashboard in Microsoft Excel.

Tools & Skills Demonstrated

• Microsoft SQL Server (SSMS / T-SQL): Table schema design, NULL constraint auditing, multi-dimensional GROUP BY aggregations, DATEDIFF turnaround metrics, Common Table Expressions (CTEs), and Window Functions (OVER(), LAG(), DENSE_RANK()).
• Microsoft Excel: Dynamic KPI cards (SUM, INDEX-MATCH), Pivot Tables, currency/percentage formatting, executive charting, and business insight synthesis.

Key Business Questions Answered

1. Annual Growth & Order Economics: How did total revenue, order volume, and Average Order Value (AOV) evolve from 2015 to 2018?
2. Regional & Category Revenue Mix: Which regions and product categories generate the highest share of total sales?
3. Shipping SLA Performance: How does average delivery turnaround time compare across Same Day, First Class, Second Class, and Standard Class?
4. Month-over-Month (MoM) Momentum: How do monthly revenues fluctuate over time and where do seasonal spikes occur?
5. Top Product Concentration: Which sub-categories rank #1 in revenue overall and within each region?

Key Insights & Recommendations

• Strong Order Economics: Generated $2,261,537 in total revenue across 4,922 unique orders at an AOV of $459.48.
• Revenue Concentration: The top 5 sub-categories—Phones ($327.8K), Chairs ($322.8K), Storage ($219.3K), Tables ($202.8K), and Binders ($200.0K)—account for $1.27M (56.3%) of total company sales, warranting priority stock monitoring.
• Fulfillment Optimization: Same Day shipping delivers near-instant turnaround, while Standard Class carries the bulk of order volume—highlighting an opportunity to audit dispatch bottlenecks on high-value Technology and Furniture orders.

Repository Structure

• 01_data_exploration.sql — Data health checks, row/order counts, and NULL audit queries.
• 02_business_analysis.sql — T-SQL queries answering the 5 core management questions.
• Retail_Sales_MIS_Dashboard_Complete.xlsx — Multi-tab Excel report and Executive Dashboard.
