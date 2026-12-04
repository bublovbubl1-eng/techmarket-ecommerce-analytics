
SET search_path TO techmarket, public;

INSERT INTO categories (category_name, description) VALUES
 ('Smartphones','Phones and mobile devices'),('Laptops','Portable computers'),
 ('Audio','Headphones and speakers'),('Accessories','Chargers, cases and cables'),
 ('Monitors','Displays and monitor arms'),('Networking','Routers and network devices'),
 ('Storage','Drives and memory'),('Gaming','Consoles and gaming gear');

INSERT INTO customers (full_name,email,city,registered_at)
SELECT 'Customer '||lpad(g::text,4,'0'),
       'customer'||g||'@example.test',
       (ARRAY['Almaty','Astana','Shymkent','Karaganda','Aktobe','Pavlodar'])[((g-1)%6)+1],
       DATE '2024-01-01'+((g*11)%700)
FROM generate_series(1,200) AS g;

INSERT INTO products (category_id,sku,product_name,brand,price,cost,stock_qty,is_active)
SELECT ((g-1)%8)+1,
       'TM-'||lpad(g::text,5,'0'),
       (ARRAY['Nova','Pulse','Aero','Vertex','Orbit','Core','View','Echo'])[((g-1)%8)+1]||' '||
       (ARRAY['S','Pro','Plus','Air','Max','Lite','X','Studio'])[((g*3-1)%8)+1]||' '||g,
       (ARRAY['Aster','Northstar','Vertex','Kite'])[((g-1)%4)+1],
       (10000+(g*7919)%390000)::numeric(12,2),
       (6000+(g*4300)%280000)::numeric(12,2),
       5+(g*7)%60,
       CASE WHEN g%17=0 THEN FALSE ELSE TRUE END
FROM generate_series(1,64) AS g;

INSERT INTO orders (customer_id,order_date,status,channel,shipping_city)
SELECT CASE WHEN g<=120 THEN g ELSE 121+((g-121)%80) END,
       TIMESTAMP '2025-01-01 09:00'+((g-1)%365)*INTERVAL '1 day'+(g%12)*INTERVAL '1 hour',
       CASE WHEN g%20=0 THEN 'cancelled' WHEN g%5=0 THEN 'shipped'
            WHEN g%7=0 THEN 'processing' ELSE 'delivered' END,
       (ARRAY['web','mobile_app','marketplace'])[((g-1)%3)+1],
       (ARRAY['Almaty','Astana','Shymkent','Karaganda','Aktobe','Pavlodar'])[((g-1)%6)+1]
FROM generate_series(1,400) AS g;

INSERT INTO order_items (order_id,product_id,quantity,unit_price,discount_pct,line_total)
SELECT o.order_id,p.product_id,
       1+((o.order_id+l.line_no)%4),
       p.price,
       ((o.order_id+l.line_no)%16)::numeric(5,2),
       round((1+((o.order_id+l.line_no)%4))*p.price*(1-((o.order_id+l.line_no)%16)/100.0),2)
FROM orders o
CROSS JOIN LATERAL generate_series(1,1+(o.order_id%3)) AS l(line_no)
JOIN products p ON p.product_id=((o.order_id*7+l.line_no*13-1)%64)+1;

WITH order_totals AS (
 SELECT order_id,round(sum(line_total),2) AS amount
 FROM order_items GROUP BY order_id
)
INSERT INTO payments (order_id,paid_at,amount,payment_method,payment_status,payment_reference)
SELECT o.order_id,o.order_date+INTERVAL '1 day',t.amount,
       (ARRAY['card','bank_transfer','cash','mobile_wallet'])[((o.order_id-1)%4)+1],
       CASE WHEN o.order_id%7=0 THEN 'pending' ELSE 'completed' END,
       'TM-PAY-'||lpad(o.order_id::text,8,'0')
FROM orders o JOIN order_totals t USING(order_id)
WHERE o.status<>'cancelled' AND o.order_id%6<>0;

INSERT INTO reviews (customer_id,product_id,rating,review_date,review_text)
SELECT CASE WHEN g<=120 THEN g ELSE 121+((g-121)%80) END,((g*11-1)%64)+1,1+(g*7)%5,
       DATE '2025-02-01'+((g*13)%320),
       CASE WHEN g%3=0 THEN 'Good value for the price.'
            WHEN g%3=1 THEN 'Works as expected.'
            ELSE 'Fast delivery and careful packaging.' END
FROM generate_series(1,150) AS g;

INSERT INTO inventory_movements (product_id,movement_type,quantity,moved_at,reason)
SELECT ((g*17-1)%64)+1,
       CASE WHEN g%3=0 THEN 'IN' ELSE 'OUT' END,
       1+(g*5)%20,
       TIMESTAMP '2025-01-01'+g*INTERVAL '2 days',
       CASE WHEN g%3=0 THEN 'Supplier replenishment' ELSE 'Customer order allocation' END
FROM generate_series(1,200) AS g;
