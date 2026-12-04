SET search_path TO techmarket, public;

-- Q1: Products within a practical price band.
SELECT sku,product_name,price FROM products WHERE price BETWEEN 50000 AND 200000 ORDER BY price;

-- Q2: Orders from selected cities and channels.
SELECT order_id,order_date,shipping_city,channel FROM orders
WHERE shipping_city IN ('Almaty','Astana') AND channel IN ('web','mobile_app') ORDER BY order_date DESC;

-- Q3: Orders that are still in progress.
SELECT order_id,customer_id,status,order_date FROM orders
WHERE status IN ('processing','shipped') ORDER BY order_date;

-- Q4: Search products by brand or name.
SELECT sku,product_name,brand FROM products
WHERE product_name ILIKE '%pro%' OR brand ILIKE 'north%' ORDER BY brand,product_name;

-- Q5: Products requiring stock review.
SELECT sku,product_name,stock_qty FROM products WHERE stock_qty<15 AND is_active=TRUE ORDER BY stock_qty;

-- Q6: Reviews with a high rating in the selected period.
SELECT product_id,rating,review_date FROM reviews
WHERE rating>=4 AND review_date BETWEEN DATE '2025-06-01' AND DATE '2025-12-31' ORDER BY review_date DESC;