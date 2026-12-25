
🚚 Supply Chain & Quick-Commerce SLA Bottleneck Analyzer


📌 Project Overview

In retail and quick-commerce operations, delayed deliveries directly impact customer retention and trigger Service Level Agreement (SLA) penalties. This project analyzes 65,752+ supply chain orders to identify shipping mode, regional, and product category bottlenecks driving low On-Time In-Full (OTIF %) and high SLA Breach rates.

📊 Key Performance Metrics

• Total Orders Analyzed: 65,752
• Overall OTIF % (On-Time In-Full): 41.84%
• Overall SLA Breach Rate: 23.68%

🔄 End-to-End Project Workflow

1. Data Preparation & Feature Engineering:
	• Cleaned raw order and shipping records (DataCo Supply Chain Dataset), handling missing values and encoding inconsistencies.
	• Engineered core operational metrics:
		• Delay_Days = Days for shipping (real) − Days for shipment (scheduled)
		• SLA_Status = Categorized orders into On-Time (<= 0 days), Minor Delay (1 day), and SLA Breach (> 1 day).
		• OTIF_Flag = Flagged orders delivered on time without cancellation.
2. Data Modeling & Custom DAX (Power BI):
	• Built dynamic DAX measures (OTIF %, SLA Breach Rate %) to track fulfillment efficiency across markets and shipping modes.
3. Root-Cause Analysis (Power BI AI Visuals):
	• Utilized Power BI's AI Decomposition Tree to drill down into cumulative delay days across Shipping Modes, Markets, and Product Categories.
4. SQL Analytical Queries:
	• Translated the core KPI and bottleneck ranking logic into modular SQL queries (CASE WHEN, CTEs, Window Functions) for database-level reporting.

🔍 Key Insights & Bottlenecks Discovered

• Shipping Mode Driver: Second Class shipping accounts for the highest concentration of SLA breaches compared to Standard Class, making it the primary operational bottleneck.
• Regional Concentration: Europe and LATAM markets contribute the highest cumulative delay days across international fulfillment routes.
• Category Impact: High-demand categories such as Cleats, Men's Footwear, and Women's Apparel experience the most frequent delivery delays.

💡 Actionable Business Recommendations

1. Shift Shipping Mix: Re-route high-priority orders in high-breach regions from Second Class to Standard or regional express hubs to reduce SLA breaches by an estimated 20–30%.
2. Pre-Stock High-Delay SKUs: Increase regional warehouse inventory allocation for top delayed categories (Cleats, Footwear, Apparel) in European fulfillment centers to cut transit lead times.
3. Automated SLA Alerts: Implement early-warning tracking for orders exceeding scheduled dispatch windows by 24 hours.

🛠️ Tools & Technologies Used

• Business Intelligence: Power BI Desktop (DAX, KPI Cards, AI Decomposition Tree)
• Querying & Logic: SQL (CTEs, CASE WHEN, DENSE_RANK Window Functions)
• Data Preparation: AI-Assisted Data Cleaning & Feature Engineering

📈 Executive Dashboard
