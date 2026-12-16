============================================================
E-COMMERCE CUSTOMER & BUSINESS INTELLIGENCE
============================================================


1. PROJECT OVERVIEW
------------------------------------------------------------

This project focuses on analysing e-commerce business data to understand sales performance, customer purchasing behaviour, product performance, seller performance, delivery operations, and customer satisfaction.

The project uses the Olist Brazilian E-commerce dataset from Kaggle.

Python was used for data cleaning and preparation, PostgreSQL was used for business analysis, and Tableau Public was used to build interactive dashboards.

The main objective is to convert raw e-commerce data into meaningful business insights that can support better decision-making.


2. BUSINESS PROBLEM
------------------------------------------------------------

E-commerce businesses handle large amounts of customer, product, seller, payment, and delivery data.

Understanding this information is important for improving business performance and customer experience.

This project explores the following business questions:

1. How does revenue change over time?
2. Which product categories contribute more to sales?
3. How many customers make repeat purchases?
4. Who are the highest-spending customers?
5. Which sellers generate higher revenue?
6. How efficiently are orders delivered?
7. Is delivery delay associated with lower customer review scores?
8. Which payment methods are commonly used by customers?


3. PROJECT OBJECTIVES
------------------------------------------------------------

1. Analyse monthly sales and revenue trends.
2. Identify top-performing product categories.
3. Understand customer purchasing behaviour.
4. Perform customer segmentation using RFM analysis.
5. Compare seller performance.
6. Analyse payment methods.
7. Evaluate delivery performance.
8. Explore customer review scores.
9. Build interactive Tableau dashboards.


4. DATASET DESCRIPTION
------------------------------------------------------------

The project uses the public Olist Brazilian E-commerce dataset available on Kaggle.

DATASET SOURCE

Brazilian E-Commerce Public Dataset by Olist

https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

The dataset contains multiple related CSV files covering orders, customers, products, sellers, payments, reviews, and order items.

DATASET TABLES
--------------

Customers            : Customer details and location
Orders               : Order status and order dates
Order Items          : Products, prices, and freight values
Products             : Product details and categories
Payments             : Payment methods and payment values
Reviews              : Customer review scores and feedback
Sellers              : Seller details
Category Translation : Portuguese to English category names

DATASET NOTE
------------

Geolocation data was excluded from this project.


5. TOOLS AND TECHNOLOGIES
------------------------------------------------------------

1. Python
2. Pandas
3. PostgreSQL
4. SQL
5. pgAdmin 4
6. Tableau Public
7. Google Colab
8. CSV Files


6. PROJECT WORKFLOW
------------------------------------------------------------

6.1 DATA COLLECTION
-------------------

1. Downloaded the public Olist dataset from Kaggle.
2. Reviewed the available CSV files.
3. Identified the relationships between the datasets.
4. Selected the tables required for business analysis.


6.2 DATA CLEANING USING PYTHON
------------------------------

Python and Pandas were used to prepare the raw datasets.

Key activities:

1. Checked missing values.
2. Identified duplicate records.
3. Reviewed data types.
4. Handled inconsistent values.
5. Converted date columns into appropriate formats.
6. Prepared cleaned CSV files for PostgreSQL.


6.3 POSTGRESQL DATABASE PREPARATION
-----------------------------------

1. Created the e-commerce analytics database.
2. Created tables for the cleaned datasets.
3. Imported the CSV files into PostgreSQL.
4. Reviewed relationships between tables.
5. Prepared SQL queries for business analysis.


6.4 SQL BUSINESS ANALYSIS
-------------------------

PostgreSQL was used to perform business-focused analysis.

SALES ANALYSIS
--------------

1. Total revenue.
2. Total orders.
3. Average order value.
4. Monthly revenue trends.
5. Monthly order trends.

CUSTOMER ANALYSIS
-----------------

1. Unique customer count.
2. One-time and repeat customers.
3. Purchase frequency.
4. Customer spending analysis.
5. RFM customer segmentation.

PRODUCT AND SELLER ANALYSIS
---------------------------

1. Top products by revenue.
2. Category revenue performance.
3. Average product price.
4. Top sellers by revenue.
5. Seller performance comparison.

DELIVERY AND REVIEW ANALYSIS
----------------------------

1. Average delivery time.
2. On-time and late deliveries.
3. Delivery delay analysis.
4. Customer review score distribution.
5. Delivery delay compared with review scores.

PAYMENT ANALYSIS
----------------

1. Payment method distribution.
2. Payment counts.
3. Payment value analysis.
4. Credit card installment analysis.

ADVANCED SQL CONCEPTS USED
--------------------------

1. Joins
2. Aggregate functions
3. GROUP BY and HAVING
4. Common Table Expressions (CTEs)
5. Window functions
6. CASE statements
7. Date and time functions
8. Views


6.5 TABLEAU PUBLIC DASHBOARDS
-----------------------------

Tableau Public was used to present the analysis through four dashboards.

DASHBOARD 1 - SALES INTELLIGENCE
--------------------------------

1. Total revenue.
2. Monthly revenue trend.
3. Top 10 product categories.
4. Customer payment method distribution.

DASHBOARD 2 - CUSTOMER INTELLIGENCE
-----------------------------------

1. One-time vs repeat customers.
2. RFM customer segments.
3. Top 10 customers by spending.
4. Customer purchase frequency.

DASHBOARD 3 - PRODUCT AND SELLER INTELLIGENCE
---------------------------------------------

1. Top 10 products by revenue.
2. Category revenue performance.
3. Top 10 sellers by revenue.
4. Seller revenue comparison.

DASHBOARD 4 - DELIVERY AND CUSTOMER SATISFACTION
------------------------------------------------

1. On-time vs late deliveries.
2. Average delivery time trend.
3. Customer satisfaction analysis.
4. Delivery delay vs review score.


7. KEY BUSINESS INSIGHTS
------------------------------------------------------------

The project investigates the following business areas:

1. Monthly revenue trends help understand changes in sales performance.

2. Category-level analysis helps identify product categories contributing more to revenue.

3. Repeat customer analysis provides information about customer retention.

4. RFM segmentation helps identify valuable and potentially inactive customer groups.

5. Seller-level analysis helps compare marketplace seller performance.

6. Delivery analysis helps identify orders delivered later than estimated.

7. Review analysis helps understand customer satisfaction.

8. Payment analysis provides insights into customer payment preferences.

Final findings and numerical results will be added after validating the SQL outputs and Tableau dashboards.


8. BUSINESS RECOMMENDATIONS
------------------------------------------------------------

1. IMPROVE CUSTOMER RETENTION

Develop suitable engagement strategies for one-time customers and customers who may be at risk of becoming inactive.

2. FOCUS ON VALUABLE CUSTOMERS

Use RFM segments to understand customer value and plan targeted engagement.

3. IMPROVE CATEGORY PLANNING

Monitor category revenue performance to support product and marketing decisions.

4. REVIEW SELLER PERFORMANCE

Compare seller revenue and operational indicators to identify improvement opportunities.

5. IMPROVE DELIVERY OPERATIONS

Investigate late deliveries and identify possible reasons for delays.

6. MONITOR CUSTOMER SATISFACTION

Review customer ratings regularly and investigate areas with lower scores.

7. UNDERSTAND PAYMENT PREFERENCES

Use payment analysis to understand customer preferences and support a better checkout experience.


9. PROJECT LIMITATIONS
------------------------------------------------------------

1. The dataset represents historical Brazilian e-commerce activity and may not reflect current market conditions.

2. Geolocation analysis was excluded.

3. Revenue calculations based on item prices do not represent net profit.

4. Freight charges are analysed separately and are not treated as profit.

5. RFM segments use project-defined scoring rules.

6. Delivery delay and review score analysis shows association, not causation.

7. Analysis is limited to the information available in the public dataset.


10. CONCLUSION
------------------------------------------------------------

This project demonstrates how Python, PostgreSQL, SQL, and Tableau Public can be used together to analyse e-commerce business performance.

By exploring sales, customer behaviour, product categories, seller performance, payment methods, delivery operations, and customer reviews, the project provides a structured view of marketplace activity.

The four Tableau dashboards present the analysis in a visual format and demonstrate how data can support business understanding and operational decision-making.


11. PROJECT STRUCTURE
------------------------------------------------------------

Project-3-Ecommerce-Analytics/
|
|-- README.md
|-- Dataset/
|-- SQL/
|-- Python/
|-- Tableau/
|-- Dashboard/
|-- Insights/


12. DATASET ATTRIBUTION
------------------------------------------------------------

Dataset : Brazilian E-Commerce Public Dataset by Olist

Source  : https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

License : CC BY-NC-SA 4.0

Please refer to the original dataset page and license terms before redistribution or commercial use.


13. AUTHOR
------------------------------------------------------------

Data Analyst Portfolio Project

Domain : E-commerce Analytics

Focus Areas : Python | PostgreSQL | SQL | Tableau Public | Business Intelligence


============================================================
END OF PROJECT DOCUMENTATION
============================================================