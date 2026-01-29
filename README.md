 Superstore Sales – Star Schema (MySQL)

 Project Overview

This project demonstrates how a **cleaned Superstore sales dataset** is converted into a **Star Schema** using **MySQL**.
The goal is to design a data warehouse structure that supports **fast analytics, reporting, and BI tools** like Power BI or Tableau.


 Dataset

* **Source**: Global Superstore Dataset (Kaggle)
* **Status**: Cleaned (duplicates and missing values handled)
* **Format**: CSV

 Star Schema Design

The data is organized into one **Fact table** and multiple **Dimension tables**.

 Fact Table

* **fact_sales**

  * Sales
  * Quantity
  * Profit
  * Foreign keys to all dimensions

 Dimension Tables

* **dim_customer** – customer details
* **dim_product** – product, category, sub-category
* **dim_region** – country, state, city, region
* **dim_date** – order date, year, month, day

This design follows **industry best practices** for data warehousing.


 What Was Done

1. Identified fact and dimension tables
2. Created dimension tables with primary keys
3. Created fact table with foreign keys
4. Inserted distinct values into dimension tables
5. Loaded sales transactions into the fact table
6. Created indexes on join keys for performance
7. Ran analytics queries using star schema joins
8. Validated record counts and key relationships
9. Created a star schema diagram


 Project Files

* `task9_star_schema.sql` – MySQL script to create star schema
* `star_schema_diagram.png` – Visual star schema diagram
* `analysis_outputs.csv` – Sample analytics output


 Sample Analysis

* Total Sales by Category
* Total Profit by Category

These queries are written using **star schema joins**, making them efficient and BI-friendly.


 Skills Demonstrated

* SQL (MySQL)
* Data Warehousing
* Star Schema Modeling
* Data Validation
* Analytics Queries
* Portfolio-ready Documentation


 How to Use

1. Import the cleaned Superstore CSV into MySQL
2. Run `task9_star_schema.sql`
3. Load dimension and fact data
4. Run analytics queries or connect to Power BI / Tableau


 Conclusion

This project shows how raw sales data can be transformed into a **well-structured data warehouse** that supports **business analytics and reporting**.


