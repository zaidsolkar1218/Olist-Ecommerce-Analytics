# Olist E-Commerce Analytics

An end-to-end Brazilian e-commerce analytics project exploring sales performance, customer purchasing behavior, product categories, payment methods, seller performance, and delivery operations using **Python, MySQL, SQL, and Power BI**.

The project transforms raw e-commerce data into clean analytical datasets, reusable SQL views, and an interactive Power BI dashboard to uncover meaningful business insights.

---

## 📊 Power BI Dashboard Preview

### 1. Home
![Home Dashboard](images/Home.png)

### 2. Executive Overview
![Executive Overview](images/executive-overview.png)

### 3. Sales & Product Analysis
![Sales & Product Analysis](images/sales-product-analysis.png)

### 4. Customer & Delivery Analysis
![Customer & Delivery Analysis](images/customer-delivery-analysis.png)

---

## 🎯 Project Objectives

- Analyze overall e-commerce sales and order performance.
- Identify top-performing product categories and sellers.
- Understand customer purchasing and repeat-purchase behavior.
- Evaluate payment methods and order values.
- Measure delivery performance and on-time delivery.
- Explore the relationship between delivery experience and customer reviews.
- Perform data cleaning, validation, and financial reconciliation.
- Build an interactive Power BI dashboard for business reporting.

---

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| Python | Data cleaning, preprocessing, and analysis |
| Pandas | Data manipulation and transformation |
| Jupyter Notebook | Exploratory data analysis and documentation |
| MySQL | Relational database management |
| SQL | Data validation, analysis, and reusable views |
| Power BI | Interactive dashboard development |
| DAX | Business metrics and calculations |
| Git & GitHub | Version control and project management |

---

## 📁 Dataset Overview

The project uses the **Brazilian E-Commerce Public Dataset by Olist**, containing information about orders, customers, products, sellers, payments, reviews, and geographical locations.

The dataset consists of nine CSV files:

| Dataset | Records | Columns |
|---|---:|---:|
| Customers | 99,441 | 5 |
| Geolocation | 1,000,163 | 5 |
| Order Items | 112,650 | 7 |
| Order Payments | 103,886 | 5 |
| Order Reviews | 99,224 | 7 |
| Orders | 99,441 | 8 |
| Products | 32,951 | 9 |
| Sellers | 3,095 | 4 |
| Category Translation | 71 | 2 |

**Dataset source:** [Brazilian E-Commerce Public Dataset by Olist – Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

---

## 🧹 Data Cleaning & Preparation

Data preparation was performed using Python and Pandas across multiple Jupyter notebooks.

### Key cleaning activities

- Inspected dataset structures, data types, missing values, and duplicates.
- Removed 261,831 exact duplicate geolocation records.
- Created a cleaned geolocation dataset containing 738,332 records.
- Flagged invalid coordinates and geographical inconsistencies.
- Translated product category names into English.
- Investigated missing review titles and messages.
- Identified duplicate review IDs.
- Validated order timestamps and delivery sequences.
- Identified unusual payment values and installment records.
- Standardized and exported cleaned datasets for analytical use.

### Data Quality Findings

| Data Quality Check | Finding |
|---|---:|
| Duplicate geolocation records removed | 261,831 |
| Invalid-coordinate flags | 27 |
| Geolocation state-conflict flags | 572 |
| Likely geolocation state errors | 8 |
| Missing review titles | 87,656 |
| Missing review messages | 58,247 |
| Duplicate review ID rows | 1,603 |
| Delivered orders missing timestamps | 23 |
| Carrier-before-approval records | 1,359 |
| Delivery-before-carrier records | 23 |

These findings were investigated and flagged rather than blindly modifying potentially meaningful source records.

---

## 🔍 Financial Reconciliation

An important part of the project was validating financial consistency between order items, payments, and order-level totals.

### Order Item Reconciliation

| Reconciliation Result | Records |
|---|---:|
| Matched | 111,158 |
| Amount mismatch | 1,489 |
| Item only | 3 |

Among the matched records, 921 had a one-cent difference and 568 had differences greater than one cent.

### Order-Level Reconciliation

| Reconciliation Result | Records |
|---|---:|
| Matched | 98,089 |
| Payment only | 775 |
| Amount mismatch | 576 |
| Item only | 1 |

The amount mismatches included both one-cent and larger differences. Payment-only records were investigated in relation to order status and payment availability.

---

## 🗄️ SQL Analysis

MySQL was used to organize the cleaned data and develop reusable analytical views.

The project includes SQL scripts for:

1. Database setup
2. Table creation
3. Data validation
4. Data quality checks
5. Analytical view creation
6. Business insights

### Analytical Views

A total of 14 reusable SQL views were created:

- `vw_business_kpis`
- `vw_category_sales`
- `vw_customer_purchase_behavior`
- `vw_delivery_performance`
- `vw_monthly_orders`
- `vw_monthly_revenue`
- `vw_order_performance`
- `vw_order_value`
- `vw_payment_analysis`
- `vw_revenue_overview`
- `vw_review_analysis`
- `vw_review_delivery`
- `vw_seller_performance`
- `vw_state_performance`

These views support reporting and business analysis across different dimensions of the e-commerce business.

---

## 📈 Key Business Metrics

The analysis produced the following metrics:

| Metric | Result |
|---|---:|
| Total Orders | 99,441 |
| Unique Customers | 96,096 |
| Total Items Sold | 112,650 |
| Product Revenue | R$13,591,643.70 |
| Freight Revenue | R$2,251,909.54 |
| Total Sales Value | R$15,843,553.24 |
| Average Delivery Time | 12.50 days |
| On-Time Delivery Rate | 91.88% |
| Average Review Score | 4.09 |
| Repeat Customers | 2,997 |

*Note: Payment value is analyzed separately from item and freight sales value because the two totals do not reconcile perfectly.*

---

## 📊 Power BI Dashboard

The final Power BI report contains four pages designed to provide an overview of business performance and detailed operational insights.

### Page 1 — Home
- Project introduction
- Dashboard navigation
- Overview of the analytical report

### Page 2 — Executive Overview
- Total Orders
- Unique Customers
- Total Items Sold
- Product Revenue
- Average Review Score
- Monthly Product Revenue Trend
- Monthly Orders Trend
- Top 10 Product Categories
- Top 10 Brazilian States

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

The report uses a consistent visual theme, KPI cards, charts, and navigation elements to make the analysis easy to explore.

---

## 📂 Project Structure

```text
Olist-Ecommerce-Analytics/
│
├── data/
│   ├── raw/
│   ├── processed/
│   └── exports/
│       └── README.md
│
├── images/
│   ├── Home.png
│   ├── executive-overview.png
│   ├── sales-product-analysis.png
│   └── customer-delivery-analysis.png
│
├── powerbi/
│   ├── Olist_Ecommerce_Analytics_Dashboard.pbix
│   └── Olist_Analytics_Theme.json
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
│   └── olist_query_index.txt
│
├── 01_data_inspection.ipynb
├── 02_data_cleaning.ipynb
├── 03_final_data_cleaning.ipynb
│
├── requirements.txt
├── .gitignore
└── README.md
```

**Note:** Raw and processed CSV datasets are excluded from GitHub to keep the repository lightweight. Download the original dataset from Kaggle to reproduce the project.

---

## 🚀 How to Run the Project

### 1. Clone the Repository

```bash
git clone https://github.com/zaidsolkar1218/Olist-Ecommerce-Analytics.git
cd Olist-Ecommerce-Analytics
```

### 2. Create a Virtual Environment

```bash
python -m venv .venv
```

Activate it on Windows:

```powershell
.venv\Scripts\activate
```

### 3. Install Dependencies

```bash
pip install -r requirements.txt
```

### 4. Download the Dataset

Download the Brazilian E-Commerce Public Dataset by Olist from Kaggle and place the original CSV files inside:

```text
data/raw/
```

### 5. Run the Notebooks

Open the project in VS Code or Jupyter Notebook and execute the notebooks in sequence:

1. `01_data_inspection.ipynb`
2. `02_data_cleaning.ipynb`
3. `03_final_data_cleaning.ipynb`

### 6. Set Up MySQL

Execute the SQL scripts in order using MySQL Workbench:

1. `01_database_setup.sql`
2. `02_table_creation.sql`
3. Import the cleaned datasets into the corresponding tables.
4. `03_data_validation.sql`
5. `04_data_quality_checks.sql`
6. `05_analysis_views.sql`
7. `06_business_insights.sql`

### 7. Open the Power BI Dashboard

Open:

```text
powerbi/Olist_Ecommerce_Analytics_Dashboard.pbix
```

If necessary, configure the data source connections for your local MySQL environment.

---

## 💡 Skills Demonstrated

- Exploratory Data Analysis (EDA)
- Data Cleaning and Preprocessing
- Data Quality Assessment
- Duplicate and Missing Value Analysis
- Financial Reconciliation
- Python and Pandas
- MySQL Database Management
- SQL Joins, Aggregations, and Analytical Views
- Business Intelligence and Reporting
- Power BI Dashboard Development
- DAX Measures and KPI Development
- Data Visualization
- Git and GitHub

---

## 👨‍💻 Author

**Zaid Naseer Solkar**

B.Tech — Computer Science and Engineering (Data Science)

- GitHub: [@zaidsolkar1218](https://github.com/zaidsolkar1218)
- Project Repository: [Olist E-Commerce Analytics](https://github.com/zaidsolkar1218/Olist-Ecommerce-Analytics)

---

*This project was developed as a data analytics portfolio project to demonstrate practical skills in Python, SQL, data quality, business analysis, and Power BI.*
