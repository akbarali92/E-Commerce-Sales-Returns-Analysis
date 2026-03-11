CREATE DATABASE ecommerce_sales;
USE ecommerce_sales;


#1: Total Profit
SELECT SUM((quantity*price*(1-discount)) - shipping_cost) AS total_profit
FROM ecommerce_sales;


#2: Revenue by City
SELECT customer_city,
SUM(quantity*price*(1-discount)) AS revenue
FROM ecommerce_sales
GROUP BY customer_city
ORDER BY revenue DESC;



#3: Top 10 Customers
SELECT customer_id,
SUM((quantity*price*(1-discount)) - shipping_cost) AS profit
FROM ecommerce_sales
GROUP BY customer_id
ORDER BY profit DESC
LIMIT 10;



#4: Category Return Rate
SELECT product_category,
AVG(returned) AS return_rate
FROM ecommerce_sales
GROUP BY product_category
ORDER BY return_rate DESC;



#5: Monthly Revenue Trend
SELECT
MONTH(order_date) AS month,
SUM(quantity*price*(1-discount)) AS revenue
FROM ecommerce_sales
GROUP BY month
ORDER BY month;