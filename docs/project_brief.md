# Project Brief: TechMarket Ecommerce Analytics

## Business context

TechMarket is a fictional online retailer of consumer electronics. Management needs a relational database that connects the product catalog and customers to orders, payments, reviews, and inventory activity.

## Objective

Design and populate a PostgreSQL database, then use SQL to answer operational and commercial questions about sales, product demand, repeat purchasing, payment completion, product reviews, and stock risk.

## Scope

The model contains eight entities: customers, categories, products, orders, order items, payments, reviews, and inventory movements. Seed records are synthetic and deterministic, so the project can be rebuilt and demonstrated consistently.

Included operations:
- Create normalized tables and enforce keys and data rules.
- Insert connected sample records with repeatable SQL.
- Demonstrate filtering, aggregation, joins, CASE, UPDATE, and DELETE.
- Calculate monthly GMV and average order value, category and product sales, repeat-customer rate, payment completion, review ratings, and low-stock products.

## Assumptions

- Currency is KZT and all prices are illustrative.
- The sample period is January through December 2025.
- Cancelled orders are excluded from GMV and product-sales analysis.
- GMV is the value of order lines before payment settlement; completed payments are reported separately.
- No personal or real retailer data is used.

## Success criteria

The three database scripts execute in order on PostgreSQL. All six query files execute without errors. Foreign keys connect operational records to their parent entities, and business results can be reproduced from the saved SQL.