SET search_path TO techmarket, public;

-- CASE: Classify products by current price.
SELECT sku,product_name,price,
       CASE WHEN price>=250000 THEN 'premium'
            WHEN price>=100000 THEN 'mid-range'
            ELSE 'budget' END AS price_segment
FROM products ORDER BY price DESC;

-- Safe DML demonstration. ROLLBACK restores both changes.
BEGIN;
UPDATE products SET price=price*1.05 WHERE product_id=1;
DELETE FROM reviews WHERE review_id=1;
ROLLBACK;