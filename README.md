# Olist E-Commerce Analytics

An end-to-end data analytics and business intelligence project built using the Brazilian E-Commerce Public Dataset by Olist. The project transforms raw marketplace data into validated analytical datasets, develops SQL business analysis, and presents actionable insights through an interactive Power BI dashboard.

## Project Overview

This project analyzes Brazilian e-commerce operations to understand sales performance, customer purchasing behavior, product trends, payment preferences, seller performance, delivery operations, and customer satisfaction.

The workflow covers data preparation, data quality assessment, financial reconciliation, SQL analysis, KPI development, and interactive dashboard creation.

## Business Objectives

- Analyze overall sales and revenue performance.
- Identify top-performing product categories and sellers.
- Understand customer purchasing and repeat-purchase behavior.
- Evaluate customer payment preferences.
- Measure delivery performance and identify operational issues.
- Analyze customer reviews and satisfaction.
- Compare product revenue across Brazilian states.
- Develop business insights to support data-driven decisions.

## Technology Stack

| Technology | Purpose |
|---|---|
| Python | Data cleaning, transformation, and validation |
| Pandas | Data manipulation and analysis |
| Jupyter Notebook | Data exploration and documentation |
| MySQL | Relational database management |
| SQL | Data validation and business analysis |
| Power BI | Interactive dashboard development |
| DAX | KPI calculations and analytical measures |
| Git & GitHub | Version control and project documentation |

## Dataset

**Source:** [Brazilian E-Commerce Public Dataset by Olist — Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

The project uses nine CSV files containing customer, order, product, payment, review, seller, and geolocation information.

| Dataset | Records |
|---|---:|
| Customers | 99,441 |
| Geolocation | 1,000,163 |
| Orders | 99,441 |
| Order Items | 112,650 |
| Payments | 103,886 |
| Reviews | 99,224 |
| Products | 32,951 |
| Sellers | 3,095 |
| Category Translations | 71 |

## Data Cleaning and Validation

Python and Pandas were used to clean, transform, and validate the raw datasets before analytical processing.

### Key Activities

- Removed 261,831 exact duplicate geolocation records.
- Aggregated geolocation information into 19,011 ZIP-code prefixes.
- Identified invalid geographic coordinates and potential state inconsistencies.
- Investigated missing review titles and messages.
- Checked duplicate review-order combinations.
- Identified inconsistent order timestamps and delivery records.
- Flagged zero-value payments and invalid installment records.
- Validated product attributes and English category translations.
- Checked referential integrity across datasets.
- Created a consolidated order-item fact table.
- Aggregated payment and review information at order level.
- Reconciled order-item values against payment records.

### Financial Reconciliation

Order-item-level reconciliation was performed to compare item and freight values against corresponding payment records.

| Reconciliation Result | Records |
|---|---:|
| Matched | 111,158 |
| Amount Mismatch | 1,489 |
| Item Only | 3 |
| **Total** | **112,650** |

The reconciliation also identified differences by severity, distinguishing exact matches, one-cent differences, and larger discrepancies.

Order-level reconciliation was performed separately to investigate payment-only records, amount mismatches, and item-only records.

## SQL Analysis

MySQL was used to organize the analytical datasets and develop 14 business-focused SQL views.

### Analytical Views

1. `vw_business_kpis`
2. `vw_category_sales`
3. `vw_customer_purchase_behavior`
4. `vw_delivery_performance`
5. `vw_monthly_orders`
6. `vw_monthly_revenue`
7. `vw_order_performance`
8. `vw_order_value`
9. `vw_payment_analysis`
10. `vw_revenue_overview`
11. `vw_review_analysis`
12. `vw_review_delivery`
13. `vw_seller_performance`
14. `vw_state_performance`

These views support KPI reporting, sales analysis, customer behavior analysis, payment analysis, seller comparisons, and delivery performance evaluation.

## Key Business Findings

### Overall Business Performance

| Metric | Result |
|---|---:|
| Total Orders | 99,441 |
| Unique Customers | 96,096 |
| Total Order Items | 112,650 |
| Product Revenue | R$13.59M |
| Freight Revenue | R$2.25M |
| Product + Freight Value | R$15.84M |
| Average Delivery Time | 12.50 days |
| Average Review Score | 4.09 / 5 |
| On-Time Delivery Rate | 91.88% |
| Repeat Customer Share | 3.12% |

*Product revenue, freight revenue, and product-plus-freight value are reported separately to maintain financial clarity.*

### Additional Insights

- Health & Beauty was the highest-revenue product category.
- São Paulo generated the highest state-level product revenue.
- Credit cards were the dominant payment method.
- 77.07% of reviews received 4 or 5 stars.
- November 2017 recorded the highest monthly product revenue.
- Orders with higher review scores had shorter average delivery times. This indicates an association, not proof of causation.
- The repeat-customer share highlights an opportunity to improve customer retention and encourage repeat purchases.

## Power BI Dashboard

An interactive Power BI dashboard was developed to present the analytical findings across four pages.

### Page 1 — Home

- Project introduction and overview.
- Navigation cards for the three analytical dashboard pages.
- Simple and consistent report navigation.

### Page 2 — Executive Overview

- Total Orders
- Unique Customers
- Total Items Sold
- Product Revenue
- Average Review Score
- Monthly Product Revenue Trend
- Monthly Orders Trend
- Top 10 Product Categories by Product Revenue
- Top 10 Brazilian States by Product Revenue

### Page 3 — Sales & Product Analysis

- Payment Method Distribution
- Order Value Distribution
- Top 10 Sellers by Product Revenue

### Page 4 — Customer & Delivery Analysis

- Average Delivery Time
- On-Time Delivery Percentage
- Average Review Score
- Total Reviews
- Customer Purchase Frequency
- Delivery Time vs. Customer Review Score
- Review Score Distribution
- Order Status Distribution

The dashboard includes KPI cards, trend charts, category comparisons, distribution charts, and interactive page navigation.

## Project Structure

```text
Olist-Ecommerce-Analytics/
│
├── data/
│   ├── raw/
│   ├── processed/
│   └── exports/
│
├── scripts/
│   ├── create_geolocation_zip.py
│   └── fix_reviews_csv.py
│
├── sql/
│   ├── 01_database_setup.sql
│   ├── 02_table_creation.sql
│   ├── 03_data_validation.sql
│   ├── 04_data_quality_checks.sql
│   ├── 05_analysis_views.sql
│   ├── 06_business_insights.sql
│   ├── olist_query_index.txt
│   └── workbench_history/
│
├── powerbi/
│   ├── Olist_Ecommerce_Analytics_Dashboard.pbix
│   └── Olist_Analytics_Theme.json
│
├── 01_data_inspection.ipynb
├── 02_data_cleaning.ipynb
├── 03_final_data_cleaning.ipynb
├── requirements.txt
├── README.md
└── .gitignore
```

## Skills Demonstrated

- Data Cleaning and Transformation
- Python and Pandas
- Exploratory Data Analysis
- SQL and Relational Database Management
- Data Quality Assessment
- Financial Reconciliation
- Business Analysis
- KPI Development
- DAX and Power BI
- Data Visualization
- Business Intelligence
- Analytical Problem Solving

## Project Status

**Completed:** Data cleaning, transformation, validation, financial reconciliation, SQL analysis, and interactive Power BI dashboard development.

The project demonstrates an end-to-end analytics workflow, from raw data preparation to business intelligence reporting.

## Dataset Source

[Brazilian E-Commerce Public Dataset by Olist — Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

---

*Developed as an end-to-end data analytics and business intelligence portfolio project.*