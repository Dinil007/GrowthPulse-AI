# GrowthPulse AI - Power BI Data Model

## Data Source

PostgreSQL

Database: GrowthPulse AI

---

# Tables to Import

## Base Tables

- customers
- orders
- order_items
- products
- sellers
- payments
- reviews
- category_translation

---

## Analytics Views

- vw_business_kpis
- vw_monthly_sales
- vw_product_performance
- vw_category_sales
- vw_customer_summary
- vw_customer_segmentation
- vw_seller_performance
- vw_payment_analysis
- vw_review_analysis
- vw_delivery_performance
- vw_customer_lifetime_value

---

# Relationships

## customers → orders

customers.customer_id

↓

orders.customer_id

Cardinality

One-to-Many

Single Direction

---

## orders → order_items

orders.order_id

↓

order_items.order_id

One-to-Many

Single Direction

---

## orders → payments

orders.order_id

↓

payments.order_id

One-to-Many

Single Direction

---

## orders → reviews

orders.order_id

↓

reviews.order_id

One-to-Many

Single Direction

---

## products → order_items

products.product_id

↓

order_items.product_id

One-to-Many

Single Direction

---

## sellers → order_items

sellers.seller_id

↓

order_items.seller_id

One-to-Many

Single Direction

---

## category_translation → products

category_translation.product_category_name

↓

products.product_category_name

One-to-Many

Single Direction

---

# Recommended Layout

Top Row

customers

products

sellers

category_translation

↓

Middle Row

orders

↓

Bottom Row

order_items

payments

reviews

Analytics Views

---

# Data Refresh

Import Mode

Manual Refresh

---

# Naming Convention

Do not rename imported tables.

Keep original PostgreSQL table names.

---

# Date Field

Primary Date

orders.order_purchase_timestamp

This field will be used for:

- Time Intelligence
- Monthly Trends
- Year Filter
- Month Filter
- Daily Sales
- Revenue Growth

---

# Notes

All dashboard pages should use the same data model.

Avoid duplicate relationships.

Use analytics views for summary visuals and base tables for drill-down visuals.