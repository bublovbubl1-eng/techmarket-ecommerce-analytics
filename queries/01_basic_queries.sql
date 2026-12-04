SET search_path TO techmarket, public;

-- Q1: Browse the newest customer accounts.
SELECT customer_id,full_name,city,registered_at FROM customers ORDER BY registered_at DESC LIMIT 15;

-- Q2: Active catalog products with current prices.
SELECT sku,product_name,brand,price,stock_qty FROM products WHERE is_active=TRUE ORDER BY product_name LIMIT 25;

-- Q3: Recent orders for a quick operations check.
SELECT order_id,customer_id,order_date,status,channel FROM orders ORDER BY order_date DESC LIMIT 20;

-- Q4: Most recently added customer reviews.
SELECT product_id,rating,review_date,review_text FROM reviews ORDER BY review_date DESC LIMIT 20;