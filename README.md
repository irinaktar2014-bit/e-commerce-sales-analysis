## Project Overview
This project analyzes an e-commerce sales dataset using MySQL to extract meaningful business insights. The goal is to demonstrate core SQL skills such as aggregation, grouping, ordering, and basic analysis commonly expected in entry-level data analysis roles.
The analysis focuses on understanding overall sales performance and identifying top-performing products based on revenue.

## Dataset Information
* Dataset Name: Olist E-commerce Dataset
* Source: Public Brazilian e-commerce dataset(Kaggle)
* Tables Used: olist_order_items_dataset

Raw CSV files are not uploaded due to GitHub file size limits. Dataset source link is provided instead.

## Business Questions Answered
1. What is the total revenue generated?
2. How many unique orders were placed?
3. What is the average order value?
4. Which productsgenerate the highest revenue?

## Tools & Technologies
* MySQL
* MySQL Workbench
* GitHub

## SQL Queries Used
1.Total Revenue
SELECT ROUND(SUM(price), 2) AS total_revenue
FROM olist_order_items_dataset;
2. Total Number of Orders
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM olist_order_items_dataset;
3. Average Order Value
SELECT ROUND(SUM(price) / COUNT(DISTINCT order_id), 2) AS avg_order_value
FROM olist_order_items_dataset;
4. Top 10 Products by Revenue
SELECT product_id,
       ROUND(SUM(price), 2) AS product_revenue
FROM olist_order_items_dataset
GROUP BY product_id
ORDER BY product_revenue desc
LIMIT 10;

## Key Insights
* A small number of products contribute a significant portion of total revenue.
* Average order value provides insight into customer purchasing behavior.
* Revenuebased product ranking helps identify high performing items.

## How to Use This Project
1. Import the olist dataset into MySQL
2. Open MySQL Workbench
3. Run the queries provided in the SQL file
4. Analyze results in the Result Grid

## Notes
* This project is designed for learning and portfolio purposes.
* Queries are intentionally kept simple and readable for interview discussions.

## Author
Irin Aktar
Aspiring Data Analyst|SQL|Data Analysis

## Dataset Source
Olist Brazilian E-commerce Dataset(Kaggle)
































