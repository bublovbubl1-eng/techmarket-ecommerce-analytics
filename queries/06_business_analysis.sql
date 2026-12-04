SET search_path TO techmarket, public;

-- Monthly GMV, order count and average order value; excludes cancelled orders.
SELECT date_trunc('month',o.order_date)::date AS month_start,
       COUNT(DISTINCT o.order_id) AS orders,
       ROUND(SUM(i.line_total),2) AS gmv,
       ROUND(SUM(i.line_total)/NULLIF(COUNT(DISTINCT o.order_id),0),2) AS average_order_value
FROM orders o JOIN order_items i USING(order_id)
WHERE o.status<>'cancelled'
GROUP BY 1 ORDER BY 1;

-- Best-selling categories by sales value.
SELECT c.category_name,SUM(i.quantity) AS units_sold,ROUND(SUM(i.line_total),2) AS sales
FROM categories c JOIN products p USING(category_id) JOIN order_items i USING(product_id)
JOIN orders o USING(order_id) WHERE o.status<>'cancelled'
GROUP BY c.category_name ORDER BY sales DESC;

-- Top 10 products by sales.
SELECT p.sku,p.product_name,SUM(i.quantity) AS units_sold,ROUND(SUM(i.line_total),2) AS sales
FROM products p JOIN order_items i USING(product_id) JOIN orders o USING(order_id)
WHERE o.status<>'cancelled' GROUP BY p.sku,p.product_name ORDER BY sales DESC LIMIT 10;

-- Repeat-customer rate: customers with 2+ non-cancelled orders / customers who purchased.
WITH per_customer AS (
 SELECT customer_id,COUNT(*) AS order_count FROM orders WHERE status<>'cancelled' GROUP BY customer_id
)
SELECT COUNT(*) AS purchasing_customers,
       COUNT(*) FILTER(WHERE order_count>=2) AS repeat_customers,
       ROUND(100.0*COUNT(*) FILTER(WHERE order_count>=2)/NULLIF(COUNT(*),0),1) AS repeat_rate_pct
FROM per_customer;

-- Inventory risk: active products below the reorder threshold.
SELECT sku,product_name,stock_qty FROM products
WHERE is_active=TRUE AND stock_qty<15 ORDER BY stock_qty,product_name;

-- Payment completion by method.
SELECT payment_method,COUNT(*) AS payment_attempts,
       COUNT(*) FILTER(WHERE payment_status='completed') AS completed,
       ROUND(100.0*COUNT(*) FILTER(WHERE payment_status='completed')/NULLIF(COUNT(*),0),1) AS completion_pct
FROM payments GROUP BY payment_method ORDER BY completion_pct DESC;

-- Average review rating by category.
SELECT c.category_name,ROUND(AVG(r.rating),2) AS avg_rating,COUNT(*) AS reviews
FROM reviews r JOIN products p USING(product_id) JOIN categories c USING(category_id)
GROUP BY c.category_name ORDER BY avg_rating DESC;