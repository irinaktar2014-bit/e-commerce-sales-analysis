SELECT COUNT(*)
FROM olist_customers_dataset;

SELECT COUNT(*)
FROM olist_orders_dataset;

SELECT COUNT(*)
FROM olist_order_items_dataset;


SELECT customer_id,customer_state
FROM olist_customers_dataset
LIMIT 5;

SELECT order_id, customer_id
FROM olist_orders_dataset
LIMIT 5;

SELECT order_id, price
FROM olist_order_items_dataset
LIMIT 5;

SELECT COUNT(*) AS customer_orders
FROM olist_customers_dataset c
JOIN olist_orders_dataset o
ON c.customer_id = o.customer_id;

SELECT COUNT(*) AS order_items
FROM olist_orders_dataset o 
JOIN olist_order_items_dataset oi 
ON o.order_id = oi.order_id;

SELECT COUNT(*) AS full_join_rows
FROM olist_customers_dataset c 
JOIN olist_orders_dataset o 
ON c.customer_id = o.customer_id
JOIN olist_order_items_dataset oi
ON o.order_id = oi.order_id;  

SELECT
      COUNT(price) AS price_count,
      MIN(price) AS min_price,
      MAX(price) AS max_price
FROM olist_order_items_dataset;

SELECT
c.customer_state,
ROUND(SUM(oi.price), 2) AS total_revenue
FROM olist_customers_dataset c 
JOIN olist_orders_dataset o 
     ON c.customer_id = o.customer_id
JOIN olist_order_items_dataset oi 
	 ON o.order_id = oi.order_id
GROUP BY c.customer_state
ORDER BY total_revenue DESC;

SELECT
	 c.customer_state,
     COUNT(DISTINCT o.order_id) AS total_orders
FROM olist_customers_dataset c 
JOIN olist_orders_dataset o 
ON c.customer_id = o.customer_id
GROUP BY c.customer_state;

SELECT
     oi.product_id,
     ROUND(SUM(oi.price), 2) AS product_revenue
FROM olist_order_items_dataset oi
GROUP BY oi.product_id
ORDER BY product_revenue DESC
LIMIT 10;     
       






       
