# GrowthPulse AI - Power BI Setup

## Objective

Connect Power BI Desktop to the GrowthPulse AI PostgreSQL database and import all required tables and analytics views.

---

# Prerequisites

Install:

- Power BI Desktop
- PostgreSQL
- Npgsql PostgreSQL Driver (if Power BI prompts for it)

Ensure the PostgreSQL server is running.

---

# Step 1: Open Power BI

Launch **Power BI Desktop**.

---

# Step 2: Get Data

Home

→ Get Data

→ PostgreSQL Database

---

# Step 3: Enter Connection Details

Server

```
localhost
```

Database

```
growthpulse_ai
```

> Replace `growthpulse_ai` with your actual PostgreSQL database name if it is different.

---

# Step 4: Authentication

Use:

- Username: your PostgreSQL username
- Password: your PostgreSQL password

Choose:

- Database Authentication

Click **Connect**.

---

# Step 5: Import Tables

Select the following base tables:

- customers
- orders
- order_items
- products
- sellers
- payments
- reviews
- category_translation

Also import these analytics views:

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

Choose:

**Import** mode.

---

# Step 6: Load Data

Click **Load**.

Wait until all tables are imported successfully.

---

# Step 7: Save Project

Save the Power BI report as:

```
GrowthPulse_AI.pbix
```

inside the `dashboards/` folder.

---

# Expected Result

The Fields pane should contain:

## Base Tables

- customers
- orders
- order_items
- products
- sellers
- payments
- reviews
- category_translation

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

No errors should appear during import.