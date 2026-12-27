# Amazon Brazil E-Commerce Data Analysis (SQL)

## Project Overview
An end-to-end SQL data analysis project exploring Amazon Brazil's e-commerce operations using **MySQL Workbench**. The analysis answers **14 structured business questions** across order, seller, product, payment, and review tables to uncover revenue drivers, delivery bottlenecks, payment preferences, and customer satisfaction trends.

## Repository Contents
* **[SQL Analysis Script](sql)** — All 14 business queries written in clean, readable SQL with comments
* **[Executive Presentation (PDF Preview)](presentation)** — Query breakdowns, key findings, and strategic business recommendations
* **[Raw Dataset](dataset/)** — Relational e-commerce tables used to build the database schema

## Dataset Overview
The relational database connects five core e-commerce tables:
1. **Orders:** Order IDs, customer IDs, order status, purchase timestamps, and delivery dates
2. **Order Items & Products:** Product categories, pricing, freight values, and item-level order mapping
3. **Sellers:** Seller IDs, locations, and fulfillment volume
4. **Payments:** Payment types (credit card, boleto, voucher, debit), installment counts, and transaction values
5. **Reviews:** Customer review scores, review timestamps, and order-level feedback

## Tools & SQL Techniques Used
* **Database & IDE:** MySQL, MySQL Workbench
* **SQL Concepts:** Multi-table `JOIN`s, Common Table Expressions (`CTE`s), Window Functions (`RANK`, `DENSE_RANK`, `ROW_NUMBER`), Subqueries, Conditional Logic (`CASE WHEN`), Date/Time Functions, and Aggregations (`GROUP BY`, `HAVING`)
* **Formatting Standard:** Consistent lowercase SQL syntax with full, readable table names for clean maintainability
* **Data Storytelling:** Executive presentation deck translating query outputs into business recommendations

## Key Business Areas Analyzed (14 Queries)
1. **Sales & Growth Trends:** Tracking order volume, seasonal revenue spikes, and high-performing product categories
2. **Payment Behavior:** Analyzing preferred payment methods, installment usage, and average order value across payment types
3. **Logistics & Delivery Performance:** Evaluating on-time vs. delayed deliveries and freight cost impact across regions
4. **Customer Reviews & Satisfaction:** Correlating delivery delays and product categories with customer review ratings
5. **Seller & Product Performance:** Identifying top-performing sellers, repeat demand categories, and revenue concentration

## Key Takeaways & Recommendations
* **Revenue, Categories & Payments:** Credit cards dominate platform GMV, and the top five product categories generate a disproportionate share of total revenue. Peak order months pinpoint when to scale warehouse capacity and marketing budgets.
* **Logistics & Last-Mile Performance:** Over 70% of fulfilled shipments concentrate in São Paulo and Rio de Janeiro, highlighting prime logistics clusters for future fulfillment center investment. Tracking regional delivery satisfaction links fulfillment delays directly to lower review scores, flagging underperforming states for targeted intervention.
* **Customer Retention & Reviews:** High-frequency buyers and top spenders define clear archetypes for a VIP loyalty tier, while segmenting non-reviewers creates a high-potential audience for automated post-purchase review nudges.
* **Seller & Catalog Optimization:** A notable cohort of registered sellers have zero fulfilled orders, representing a major seller re-engagement opportunity. Isolating zero-order ("dead") listings allows operations to prune inactive stock and improve marketplace search relevance.
