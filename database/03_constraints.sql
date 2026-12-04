-- Add relational integrity and business rules after loading the seed data.
SET search_path TO techmarket, public;

ALTER TABLE customers ALTER COLUMN full_name SET NOT NULL;
ALTER TABLE customers ALTER COLUMN email SET NOT NULL;
ALTER TABLE customers ALTER COLUMN city SET NOT NULL;
ALTER TABLE customers ALTER COLUMN registered_at SET NOT NULL;
ALTER TABLE customers ADD CONSTRAINT pk_customers PRIMARY KEY(customer_id);
ALTER TABLE customers ADD CONSTRAINT uq_customers_email UNIQUE(email);

ALTER TABLE categories ALTER COLUMN category_name SET NOT NULL;
ALTER TABLE categories ADD CONSTRAINT pk_categories PRIMARY KEY(category_id);
ALTER TABLE categories ADD CONSTRAINT uq_categories_name UNIQUE(category_name);

ALTER TABLE products ALTER COLUMN category_id SET NOT NULL;
ALTER TABLE products ALTER COLUMN sku SET NOT NULL;
ALTER TABLE products ALTER COLUMN product_name SET NOT NULL;
ALTER TABLE products ALTER COLUMN price SET NOT NULL;
ALTER TABLE products ALTER COLUMN cost SET NOT NULL;
ALTER TABLE products ALTER COLUMN stock_qty SET NOT NULL;
ALTER TABLE products ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE products ADD CONSTRAINT pk_products PRIMARY KEY(product_id);
ALTER TABLE products ADD CONSTRAINT uq_products_sku UNIQUE(sku);
ALTER TABLE products ADD CONSTRAINT fk_products_category FOREIGN KEY(category_id) REFERENCES categories(category_id);
ALTER TABLE products ADD CONSTRAINT ck_products_price CHECK(price>=0 AND cost>=0);
ALTER TABLE products ADD CONSTRAINT ck_products_stock CHECK(stock_qty>=0);

ALTER TABLE orders ALTER COLUMN customer_id SET NOT NULL;
ALTER TABLE orders ALTER COLUMN order_date SET NOT NULL;
ALTER TABLE orders ALTER COLUMN status SET NOT NULL;
ALTER TABLE orders ALTER COLUMN channel SET NOT NULL;
ALTER TABLE orders ADD CONSTRAINT pk_orders PRIMARY KEY(order_id);
ALTER TABLE orders ADD CONSTRAINT fk_orders_customer FOREIGN KEY(customer_id) REFERENCES customers(customer_id);
ALTER TABLE orders ADD CONSTRAINT ck_orders_status CHECK(status IN ('processing','shipped','delivered','cancelled'));
ALTER TABLE orders ADD CONSTRAINT ck_orders_channel CHECK(channel IN ('web','mobile_app','marketplace'));

ALTER TABLE order_items ALTER COLUMN order_id SET NOT NULL;
ALTER TABLE order_items ALTER COLUMN product_id SET NOT NULL;
ALTER TABLE order_items ALTER COLUMN quantity SET NOT NULL;
ALTER TABLE order_items ALTER COLUMN unit_price SET NOT NULL;
ALTER TABLE order_items ALTER COLUMN discount_pct SET NOT NULL;
ALTER TABLE order_items ALTER COLUMN line_total SET NOT NULL;
ALTER TABLE order_items ADD CONSTRAINT pk_order_items PRIMARY KEY(order_item_id);
ALTER TABLE order_items ADD CONSTRAINT fk_items_order FOREIGN KEY(order_id) REFERENCES orders(order_id);
ALTER TABLE order_items ADD CONSTRAINT fk_items_product FOREIGN KEY(product_id) REFERENCES products(product_id);
ALTER TABLE order_items ADD CONSTRAINT uq_order_product UNIQUE(order_id,product_id);
ALTER TABLE order_items ADD CONSTRAINT ck_items_values CHECK(quantity>0 AND unit_price>=0 AND discount_pct BETWEEN 0 AND 100 AND line_total>=0);

ALTER TABLE payments ALTER COLUMN order_id SET NOT NULL;
ALTER TABLE payments ALTER COLUMN amount SET NOT NULL;
ALTER TABLE payments ALTER COLUMN payment_method SET NOT NULL;
ALTER TABLE payments ALTER COLUMN payment_status SET NOT NULL;
ALTER TABLE payments ALTER COLUMN payment_reference SET NOT NULL;
ALTER TABLE payments ADD CONSTRAINT pk_payments PRIMARY KEY(payment_id);
ALTER TABLE payments ADD CONSTRAINT fk_payments_order FOREIGN KEY(order_id) REFERENCES orders(order_id);
ALTER TABLE payments ADD CONSTRAINT uq_payment_reference UNIQUE(payment_reference);
ALTER TABLE payments ADD CONSTRAINT ck_payment_amount CHECK(amount>0);
ALTER TABLE payments ADD CONSTRAINT ck_payment_method CHECK(payment_method IN ('card','bank_transfer','cash','mobile_wallet'));
ALTER TABLE payments ADD CONSTRAINT ck_payment_status CHECK(payment_status IN ('completed','pending','failed'));

ALTER TABLE reviews ALTER COLUMN customer_id SET NOT NULL;
ALTER TABLE reviews ALTER COLUMN product_id SET NOT NULL;
ALTER TABLE reviews ALTER COLUMN rating SET NOT NULL;
ALTER TABLE reviews ADD CONSTRAINT pk_reviews PRIMARY KEY(review_id);
ALTER TABLE reviews ADD CONSTRAINT fk_reviews_customer FOREIGN KEY(customer_id) REFERENCES customers(customer_id);
ALTER TABLE reviews ADD CONSTRAINT fk_reviews_product FOREIGN KEY(product_id) REFERENCES products(product_id);
ALTER TABLE reviews ADD CONSTRAINT ck_reviews_rating CHECK(rating BETWEEN 1 AND 5);

ALTER TABLE inventory_movements ALTER COLUMN product_id SET NOT NULL;
ALTER TABLE inventory_movements ALTER COLUMN movement_type SET NOT NULL;
ALTER TABLE inventory_movements ALTER COLUMN quantity SET NOT NULL;
ALTER TABLE inventory_movements ADD CONSTRAINT pk_inventory_movements PRIMARY KEY(movement_id);
ALTER TABLE inventory_movements ADD CONSTRAINT fk_inventory_product FOREIGN KEY(product_id) REFERENCES products(product_id);
ALTER TABLE inventory_movements ADD CONSTRAINT ck_inventory_type CHECK(movement_type IN ('IN','OUT'));
ALTER TABLE inventory_movements ADD CONSTRAINT ck_inventory_quantity CHECK(quantity>0);

CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_orders_customer_date ON orders(customer_id,order_date);
CREATE INDEX idx_orders_status_date ON orders(status,order_date);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_payments_status_date ON payments(payment_status,paid_at);
CREATE INDEX idx_reviews_product_rating ON reviews(product_id,rating);
CREATE INDEX idx_inventory_product_date ON inventory_movements(product_id,moved_at);