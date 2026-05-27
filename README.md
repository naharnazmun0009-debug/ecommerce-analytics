# E-Commerce Sales Analytics

An end-to-end data analytics project analyzing two years of Indian e-commerce transaction data using Python, SQL, and Power BI.

This project focuses on uncovering business insights related to sales performance, customer behavior, delivery efficiency, and product trends through data cleaning, exploratory data analysis, customer segmentation, KPI reporting, and dashboard development.

---

# Project Overview

This project was built to answer real-world business questions that an e-commerce company may face, such as:

- Is the business growing over time?
- Which product categories generate the highest revenue?
- Are customers making repeat purchases?
- Does delivery speed affect customer satisfaction?
- Which customers should be targeted for retention campaigns?

The dataset contains:

- **9,600 Orders**
- **3,000 Customers**
- **80 Products**
- **50 Sellers**
- Time period from **January 2022 – December 2023**

---

# Project Structure

```text
ecommerce-analytics/
│
├── data/
│   ├── raw/
│   │   ├── orders.csv
│   │   ├── order_items.csv
│   │   ├── customers.csv
│   │   ├── products.csv
│   │   └── sellers.csv
│   │
│   └── processed/
│       ├── orders_clean.csv
│       ├── items_clean.csv
│       ├── monthly.csv
│       ├── category_perf.csv
│       ├── product_perf.csv
│       ├── state_perf.csv
│       ├── rfm.csv
│       ├── rfm_segments.csv
│       ├── payment_split.csv
│       └── kpis.csv
│
├── notebooks/
│   └── ecommerce_analysis.ipynb
│
├── sql/
│   └── queries.sql
│
├── dashboard/
│   ├── ecommerce_dashboard.pbix
│   └── powerbi_guide.md
│
├── reports/
│   └── insights_and_recommendations.md
│
├── images/
│
└── README.md
```

---

# Tools & Technologies Used

| Tool | Purpose |
|------|----------|
| Python 3.10 | Data Cleaning & Analysis |
| Pandas & NumPy | Data Manipulation |
| Matplotlib & Seaborn | Data Visualization |
| SQLite / SQL | Business Query Analysis |
| Power BI | Interactive Dashboard |
| Jupyter Notebook | Analysis Workflow |
| Git & GitHub | Version Control |

---

# Key Business KPIs

| KPI | Value |
|-----|-------|
| Total Revenue | ₹1.13 Crore |
| Delivered Orders | 6,883 |
| Unique Customers | 2,635 |
| Average Order Value | ₹16,427 |
| Repeat Purchase Rate | 72.9% |
| Average Delivery Days | 5.3 Days |
| Average Review Score | 3.77 / 5 |
| Cancellation Rate | 7.2% |

---

# Project Workflow

## 1. Data Cleaning

- Removed duplicate records
- Handled missing values
- Converted datetime columns
- Treated extreme outliers
- Merged multiple datasets into a single analysis-ready dataset

---

## 2. Exploratory Data Analysis (EDA)

Performed detailed analysis on:

- Monthly Revenue Trends
- Product Category Performance
- Customer Purchase Patterns
- Delivery Performance
- Customer Reviews
- Geographic Sales Distribution
- Payment Methods
- Pareto Product Analysis

---

## 3. Customer Segmentation (RFM Analysis)

Customers were segmented based on:

- **Recency** → Last Purchase Date
- **Frequency** → Number of Purchases
- **Monetary Value** → Total Spend

Created customer groups such as:

- Champions
- Loyal Customers
- Potential Loyalists
- At Risk Customers
- Lost Customers

---

## 4. SQL Analysis

Performed business analysis using SQL queries including:

- Aggregations
- Joins
- CTEs
- Window Functions
- Ranking Queries
- Revenue & Customer Analysis

A total of **22 SQL queries** were written for business insights.

---

## 5. Power BI Dashboard

Developed a 3-page interactive dashboard covering:

### Executive Overview
- Revenue KPIs
- Sales Trends
- Order Performance

### Customer Analytics
- RFM Segmentation
- Repeat Customers
- Customer Behavior

### Product & Operations
- Product Performance
- Delivery Analysis
- Category Insights

---

# Key Insights

### 1. Strong Seasonal Sales Growth
Revenue showed significant growth during festival seasons, especially in October and November.

### 2. Electronics & Furniture Drive Revenue
These categories generated the highest overall revenue contribution.

### 3. Faster Deliveries Improve Customer Satisfaction
Orders delivered within 3 days received noticeably better review scores.

### 4. Customer Retention Opportunity
Around 27% of customers were one-time buyers, indicating potential for retention campaigns.

### 5. Pareto Product Distribution
Approximately 20% of products generated nearly 80% of total revenue.

### 6. At-Risk Customer Identification
RFM analysis helped identify inactive customers for targeted retention strategies.

---

# Dashboard Preview

## Monthly Revenue Trend
![Monthly Revenue](images/01_monthly_revenue_trend.png)

## Category Performance
![Category Analysis](images/02_category_analysis.png)

## RFM Segmentation
![RFM Segmentation](images/06_rfm_segmentation.png)

## Delivery vs Customer Satisfaction
![Delivery Satisfaction](images/05_delivery_satisfaction.png)

## Product Pareto Analysis
![Product Analysis](images/08_product_analysis.png)

---

# Power BI Dashboard

## Executive Overview
![Executive Overview](images/page1_overview.png)

## Customer Analytics
![Customer Analytics](images/page2_customers.png)

## Product & Operations
![Product Operations](images/page3_products.png)

---

# How to Run the Project

## 1. Clone the Repository

```bash
git clone https://github.com/naharnazmun0009-debug/ecommerce-analytics.git
cd ecommerce-analytics
```

## 2. Install Dependencies

```bash
pip install pandas numpy matplotlib seaborn scikit-learn jupyter notebook
```

## 3. Run Jupyter Notebook

```bash
jupyter notebook notebooks/ecommerce_analysis.ipynb
```

## 4. Open Power BI Dashboard

Open:

```text
dashboard/ecommerce_dashboard.pbix
```

using Power BI Desktop.

---

# Skills Demonstrated

- Data Cleaning & Preprocessing
- Exploratory Data Analysis (EDA)
- SQL Querying
- Customer Segmentation
- KPI Reporting
- Data Visualization
- Dashboard Development
- Business Insight Generation
- Power BI Reporting
- Git & GitHub Collaboration

---

# Future Improvements

- Cohort Retention Analysis
- Revenue Forecasting
- Customer Lifetime Value (CLV) Prediction
- Recommendation System
- A/B Testing Framework

---

# Contributors

## Ayesha Nazmun Nahar
- GitHub: https://github.com/naharnazmun0009-debug
- LinkedIn: https://linkedin.com/in/ayesha-nazmun-nahar-284b4134a
- Email: it2023094@rcciit.org.in

## Rishu Kumar
- GitHub: https://github.com/rishukumar68
- LinkedIn: https://linkedin.com/in/rishu-kumar-84092b27a
- Email: rishukrhfc2004@gmail.com

---

## Contribution
-This project was collaboratively developed by a 2-member team using GitHub for version control and project management.

### Team Contributions

- **Ayesha Nazmun Nahar**
  - Data cleaning and preprocessing
  - Exploratory data analysis (EDA)
  - Dashboard design and documentation

- **Rishu Kumar**
  - SQL analysis and business queries
  - Customer segmentation analysis
  - Business insights and reporting
# License

This project is for educational and portfolio purposes only.
