# Database Documentation

## Platform and schema

- DBMS: PostgreSQL 15 or newer
- Database: techmarket_analytics
- Schema: techmarket
- Currency: illustrative KZT
- SQL execution order: create tables → insert data → apply constraints

## Entity map

| Table | Purpose |
|---|---|
| customers | Customer identity, email, city, registration date |
| categories | Product category catalogue |
| products | SKU, category, brand, price, cost, stock and active flag |
| orders | Customer order header, timestamp, status, channel, destination city |
| order_items | Product lines, quantity, captured unit price, discount and line total |
| payments | Payment amount, method, state and unique reference |
| reviews | Customer rating and text for a product |
| inventory_movements | Incoming and outgoing stock events |

## Relationships

- categories 1:M products
- customers 1:M orders
- orders 1:M order_items
- products 1:M order_items
- orders 1:M payments
- customers 1:M reviews
- products 1:M reviews
- products 1:M inventory_movements

order_items is the transactional bridge between orders and products. It records the unit price and discount at the time of purchase, so later catalogue price changes do not rewrite historical line values.

## Integrity and performance

03_constraints.sql adds primary keys to every table, foreign keys for the relationships above, and unique rules for customer email, category name, product SKU, payment reference, and one product per order line. CHECK constraints limit statuses, payment methods, ratings, quantities, discounts, stock and prices to valid ranges.

Indexes support common lookups by product category, customer and order date, order status, product sales, payment status/date, review rating, and inventory history.

## Measures

- Line sales: order_items.line_total.
- GMV: sum of line totals for orders whose status is not cancelled.
- Average order value: GMV divided by distinct non-cancelled orders.
- Completed payments: sum of payments.amount where payment_status='completed'.
- Repeat-customer rate: customers with at least two non-cancelled orders divided by customers with at least one non-cancelled order.
- Low-stock products: active products with fewer than 15 units.

These are training metrics on generated data, not audited revenue or forecasts.

## Script guide

1. database/01_create_tables.sql resets and creates the techmarket schema and eight tables.
2. database/02_insert_data.sql inserts synthetic data and dates spanning 2025.
3. database/03_constraints.sql applies keys, checks, unique rules and indexes.
4. queries/01_basic_queries.sql demonstrates sorted catalogue/customer/order views.
5. queries/02_filtering.sql demonstrates conditions, ranges, text matching and null-safe filtering.
6. queries/03_aggregation.sql demonstrates counts, sums, averages, grouping and HAVING.
7. queries/04_joins.sql demonstrates INNER, LEFT, RIGHT, FULL OUTER JOIN, and UNION.
8. queries/05_case_update_delete.sql demonstrates conditional labels and reversible DML.
9. queries/06_business_analysis.sql calculates decision-support metrics.

## Reset and repeat

01_create_tables.sql intentionally runs DROP SCHEMA IF EXISTS techmarket CASCADE; it removes all objects and data within this project schema before rebuilding. Do not rerun 02_insert_data.sql on a populated schema, as it will attempt to insert the same unique seed values again.