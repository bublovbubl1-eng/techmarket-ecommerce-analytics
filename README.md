# TechMarket Ecommerce Analytics

A PostgreSQL project for analyzing a fictional consumer-electronics store. The database covers customers, products, categories, orders, order lines, payments, reviews, and inventory movements.

## Project structure

- docs/ - project brief, database guide, ERD image, and final report.
- database/ - table creation, synthetic seed data, and integrity constraints.
- queries/ - basic selection, filtering, aggregation, joins, DML demo, and business analysis.
- results/query_results/ - CSV snapshots produced from the included business queries.
- results/analysis_summary.md - findings from the reproducible synthetic dataset.
- presentation/final_presentation.pdf - 8-slide Kazakh-language presentation; schema identifiers and SQL keywords retain their original spelling.

## Run in pgAdmin 4

1. Create a database named techmarket_analytics.
2. Open Query Tool connected to that database.
3. Run the database scripts in order:
   - database/01_create_tables.sql
   - database/02_insert_data.sql
   - database/03_constraints.sql
4. Run query files from queries/ as needed. The SQL targets the techmarket schema.

01_create_tables.sql drops and recreates the techmarket schema. Running it again removes the schema's current data. Run 02_insert_data.sql once after schema creation; repeating it without resetting the schema causes duplicate data. 05_case_update_delete.sql ends with ROLLBACK, so its demonstration changes are undone.

## Dataset

The seed data is generated for coursework and does not describe a real retailer. It includes 200 customers, 8 categories, 64 products, 400 orders, 800 order lines, 320 payment records, 150 reviews, and 200 inventory movements. The sample period is 2025.

All monetary values are illustrative KZT. The business analysis distinguishes gross value of non-cancelled order lines (GMV) from completed payment amounts.