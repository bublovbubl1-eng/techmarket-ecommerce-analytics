SET search_path TO techmarket, public;

-- Q1: Orders by lifecycle status.
SELECT status,COUNT(*) AS order_count FROM orders GROUP BY status ORDER BY order_count DESC;

-- Q2: Overall completed payment totals.
SELECT COUNT(*) AS payment_count,SUM(amount) AS revenue,ROUND(AVG(amount),2) AS average_payment
FROM payments WHERE payment_status='completed';

-- Q3: Monthly order count and gross merchandise value (non-cancelled orders).
SELECT date_trunc('month',o.order_date)::date AS month_start,COUNT(DISTINCT o.order_id) AS orders,
       ROUND(SUM(i.line_total),2) AS sales
FROM orders o JOIN order_items i USING(order_id)
WHERE o.status<>'cancelled' GROUP BY 1 ORDER BY 1;

-- Q4: Average product rating.
SELECT ROUND(AVG(rating),2) AS average_rating,COUNT(*) AS review_count FROM reviews;

-- Q5: Categories with at least 40 sold units.
SELECT c.category_name,SUM(i.quantity) AS units_sold
FROM categories c JOIN products p USING(category_id) JOIN order_items i USING(product_id)
JOIN orders o USING(order_id) WHERE o.status<>'cancelled'
GROUP BY c.category_name HAVING SUM(i.quantity)>=40 ORDER BY units_sold DESC;

-- Q6: Customer purchase frequency.
SELECT customer_id,COUNT(*) AS order_count FROM orders WHERE status<>'cancelled'
GROUP BY customer_id HAVING COUNT(*)>=3 ORDER BY order_count DESC;