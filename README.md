# SQL Sales Order Analysis

## Project Overview

This project focuses on analyzing sales order data using SQL and dimensional modeling techniques in MySQL Workbench.

The project simulates a real-world Business Intelligence and Data Analytics workflow including:

- Data importing and transformation
- Data cleaning and preprocessing
- Fact and dimension table creation
- Dimensional modeling
- Business KPI analysis
- Delivery performance tracking
- Trend analysis and operational insights

The main objective of this project is to transform raw sales order data into a structured analytical model and generate meaningful business insights using SQL.

---

# Business Problem

Businesses often face challenges in:

- Tracking product demand
- Monitoring delivery performance
- Understanding customer purchasing behavior
- Identifying operational inefficiencies
- Analyzing sales trends across time periods
- Evaluating category and city performance

This project addresses these challenges through SQL-based business analysis and dimensional modeling.

---

# Project Architecture

This project follows a dimensional modeling approach using a star schema structure.

## Fact Table

- `fact_orders`

## Dimension Tables

- `dim_customers`
- `dim_products`
- `dim_dates`

This structure improves:

- Query performance
- Data organization
- Reporting efficiency
- Analytical scalability

---

# Schema Design

![Schema Design](screenshots/schema_design.png)

---

# SQL Workflow

The project was developed through multiple SQL stages:

```text
01_database_schema.sql
02_importing_csv.sql
03_creating_dimension_tables.sql
04_data_cleaning.sql
05_business_queries.sql
06_final_analysis.sql
```

---

# Database Schema Creation

The project begins with creating the raw transactional table structure used to store sales order data.

Main columns include:

- Order Information
- Customer Information
- Product Information
- Category Details
- Order Quantity
- Delivery Quantity
- Date Attributes

---

# Data Importing

The dataset was imported into MySQL using:

- `LOAD DATA LOCAL INFILE`
- CSV formatting techniques
- Delimiter handling
- Data loading configurations

---

# Data Cleaning & Transformation

Several preprocessing operations were applied including:

- Date formatting transformation
- Replacing inconsistent symbols
- Converting raw date strings into SQL date formats
- Creating structured analytical dimensions
- Cleaning transactional records

SQL functions used include:

- `REPLACE()`
- `STR_TO_DATE()`
- `DISTINCT`
- Aggregate functions

---

# Dimensional Modeling

Dimension tables were created to normalize the raw transactional dataset into a Business Intelligence friendly structure.

The dimensional model includes:

- Customer Dimension
- Product Dimension
- Date Dimension

This improves:

- Query readability
- Scalability
- Analytical performance
- Reporting capabilities

---

# Business Analysis Performed

The project includes multiple analytical queries focused on:

- Total order analysis
- Product demand analysis
- Delivery efficiency analysis
- Category performance analysis
- Customer purchasing behavior
- City-wise order distribution
- Monthly sales trends
- Weekly operational trends
- Low delivery performance identification

---

# Key SQL Concepts Used

## SQL Concepts

- SELECT Statements
- Aggregate Functions
- GROUP BY
- HAVING
- ORDER BY
- DISTINCT
- Subqueries
- Data Cleaning Functions
- Date Functions

## Data Modeling Concepts

- Star Schema
- Fact Tables
- Dimension Tables
- Data Normalization
- Analytical Modeling

---

# Query Result Screenshots

## Top Products Analysis

![Top Products](screenshots/query_1_top_products.png)

---

## City-wise Order Analysis

![City Analysis](screenshots/query_2_city_analysis.png)

---

## Monthly Sales Trend

![Monthly Trend](screenshots/query_3_monthly_trend.png)

---

## Delivery Performance Analysis

![Delivery Performance](screenshots/query_4_delivery_performance.png)

---

# SQL Workbench Environment

![Workbench](screenshots/sql_workbench_overview.png)

---

# Key Insights

Some important insights generated from the analysis include:

- Identification of high-demand products
- Recognition of top-performing categories
- Delivery efficiency evaluation
- Detection of operational bottlenecks
- Understanding customer ordering behavior
- Trend analysis across multiple periods
- Business performance monitoring

---

# Dataset Notice

The original dataset used in this project is not publicly shared due to internship/project confidentiality and data-sharing policies.

This repository is intended to demonstrate:

- SQL development skills
- Dimensional modeling techniques
- Business analysis workflows
- Analytical querying
- Data transformation processes

All SQL scripts and screenshots are included for educational and portfolio purposes only.

---

# Tools & Technologies

- MySQL
- MySQL Workbench
- SQL
- Data Modeling
- Business Intelligence Concepts
- Data Analysis

---

# Folder Structure

```text
sql-sales-order-analysis/
│
├── screenshots/
│   ├── query_1_top_products.png
│   ├── query_2_city_analysis.png
│   ├── query_3_monthly_trend.png
│   ├── query_4_delivery_performance.png
│   ├── schema_design.png
│   └── sql_workbench_overview.png
│
├── sql_queries/
│   ├── 01_database_schema.sql
│   ├── 02_importing_csv.sql
│   ├── 03_creating_dimension_tables.sql
│   ├── 04_data_cleaning.sql
│   ├── 05_business_queries.sql
│   └── 06_final_analysis.sql
│
└── README.md
```

---

# Learning Outcomes

Through this project, I strengthened my skills in:

- Writing analytical SQL queries
- Structuring dimensional models
- Cleaning and transforming raw data
- Generating business insights from transactional datasets
- Designing BI-ready data structures
- Organizing professional SQL portfolio projects

---

# Author

## Yahya Sleiman

Aspiring Data Analyst passionate about:

- SQL
- Power BI
- Data Analytics
- Business Intelligence
- Data Storytelling

### Connect With Me

- LinkedIn: www.linkedin.com/in/yahya-sleiman-6b742a356
- GitHub: https://github.com/yahya-slmn
- Portfolio: https://yahya-datafolio.netlify.app/
  
---

# Project Status

Completed and added as part of my Data Analytics portfolio projects.
