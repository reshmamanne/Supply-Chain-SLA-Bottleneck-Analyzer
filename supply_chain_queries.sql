-- ============================================================================
-- Project: Supply Chain & Quick-Commerce SLA Bottleneck Analyzer
-- Description: SQL queries to calculate Delay Days, OTIF %, SLA Breach Rate %,
--              and rank regional/category delivery bottlenecks.
-- ============================================================================
-- 1. Base CTE: Calculate Delay Days, SLA Status, and OTIF Flag
WITH Order_SLA_Metrics AS (
SELECT
Order_Id,
Market,
Order_Region,
Shipping_Mode,
Category_Name,
Order_Status,
Days_for_shipping_real,
Days_for_shipment_scheduled,
(Days_for_shipping_real - Days_for_shipment_scheduled) AS Delay_Days,
CASE
WHEN (Days_for_shipping_real - Days_for_shipment_scheduled) <= 0 THEN 'On-Time'
WHEN (Days_for_shipping_real - Days_for_shipment_scheduled) = 1 THEN 'Minor Delay'
ELSE 'SLA Breach'
END AS SLA_Status,
CASE
WHEN (Days_for_shipping_real - Days_for_shipment_scheduled) <= 0
AND Order_Status <> 'CANCELED' THEN 1
ELSE 0
END AS OTIF_Flag
FROM supply_chain_orders
)
-- 2. Overall Executive KPIs (Total Orders, OTIF %, SLA Breach Rate %)
SELECT
COUNT(DISTINCT Order_Id) AS Total_Orders,
ROUND(SUM(OTIF_Flag) * 100.0 / COUNT(), 2) AS OTIF_Percentage,
ROUND(SUM(CASE WHEN SLA_Status = 'SLA Breach' THEN 1 ELSE 0 END) * 100.0 / COUNT(), 2) AS SLA_Breach_Percentage,
ROUND(AVG(Delay_Days), 2) AS Avg_Delay_Days
FROM Order_SLA_Metrics;
-- 3. SLA Breach Rate & OTIF % by Shipping Mode
WITH Order_SLA_Metrics AS (
SELECT
Shipping_Mode,
Order_Status,
(Days_for_shipping_real - Days_for_shipment_scheduled) AS Delay_Days,
CASE
WHEN (Days_for_shipping_real - Days_for_shipment_scheduled) > 1 THEN 1
ELSE 0
END AS Is_Breach,
CASE
WHEN (Days_for_shipping_real - Days_for_shipment_scheduled) <= 0
AND Order_Status <> 'CANCELED' THEN 1
ELSE 0
END AS OTIF_Flag
FROM supply_chain_orders
)
SELECT
Shipping_Mode,
COUNT() AS Total_Orders,
ROUND(SUM(OTIF_Flag) * 100.0 / COUNT(), 2) AS OTIF_Percentage,
ROUND(SUM(Is_Breach) * 100.0 / COUNT(*), 2) AS SLA_Breach_Rate
FROM Order_SLA_Metrics
GROUP BY Shipping_Mode
ORDER BY SLA_Breach_Rate DESC;
-- 4. Top 3 Worst Delay Product Categories per Market (Window Function)
WITH Category_Breaches AS (
SELECT
Market,
Category_Name,
COUNT(*) AS Total_Orders,
SUM(CASE WHEN (Days_for_shipping_real - Days_for_shipment_scheduled) > 1 THEN 1 ELSE 0 END) AS Total_Breaches,
DENSE_RANK() OVER (
PARTITION BY Market
ORDER BY SUM(CASE WHEN (Days_for_shipping_real - Days_for_shipment_scheduled) > 1 THEN 1 ELSE 0 END) DESC
) AS Bottleneck_Rank
FROM supply_chain_orders
GROUP BY Market, Category_Name
)
SELECT
Market,
Category_Name,
Total_Orders,
Total_Breaches,
Bottleneck_Rank
FROM Category_Breaches
WHERE Bottleneck_Rank <= 3
ORDER BY Market, Bottleneck_Rank;