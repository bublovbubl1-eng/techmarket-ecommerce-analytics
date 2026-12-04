SET search_path TO techmarket, public;

-- Q1: Order header and customer details.
SELECT o.order_id,c.full_name,c.city,o.order_date,o.status
FROM orders o INNER JOIN customers c USING(customer_id) ORDER BY o.order_date DESC LIMIT 25;

-- Q2: Every category, including categories without products.
SELECT c.category_name,p.product_name,p.price
FROM categories c LEFT JOIN products p USING(category_id) ORDER BY c.category_name,p.product_name;

-- Q3: Product sales across order lines, with category names.
SELECT p.sku,p.product_name,c.category_name,SUM(i.quantity) AS units,
       ROUND(SUM(i.line_total),2) AS sales
FROM order_items i JOIN products p USING(product_id) JOIN categories c USING(category_id)
JOIN orders o USING(order_id) WHERE o.status<>'cancelled'
GROUP BY p.sku,p.product_name,c.category_name ORDER BY sales DESC LIMIT 20;

-- Q4: All products plus any reviews, retaining products that have no review.
SELECT p.product_name,r.rating,r.review_date
FROM reviews r RIGHT JOIN products p USING(product_id) ORDER BY p.product_name;

-- Q5: Combine shipped and processing order IDs into one list.
SELECT order_id,'shipped'::text AS group_name FROM orders WHERE status='shipped'
UNION
SELECT order_id,'processing'::text FROM orders WHERE status='processing' ORDER BY order_id;

-- Q6: Customers and their orders, retaining unmatched rows on both sides.
SELECT c.customer_id,c.full_name,o.order_id,o.status
FROM customers c FULL OUTER JOIN orders o USING(customer_id) ORDER BY c.customer_id,o.order_id;