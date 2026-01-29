
-- task9_star_schema.sql
-- STAR SCHEMA FOR SUPERSTORE (MYSQL)

CREATE DATABASE IF NOT EXISTS superstore_dw;
USE superstore_dw;

-- DIMENSIONS
CREATE TABLE dim_customer (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(255),
    segment VARCHAR(100)
);

CREATE TABLE dim_product (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(255),
    category VARCHAR(100),
    sub_category VARCHAR(100)
);

CREATE TABLE dim_region (
    region_id INT AUTO_INCREMENT PRIMARY KEY,
    region VARCHAR(100),
    country VARCHAR(100),
    state VARCHAR(100),
    city VARCHAR(100)
);

CREATE TABLE dim_date (
    date_id INT AUTO_INCREMENT PRIMARY KEY,
    order_date DATE,
    year INT,
    month INT,
    day INT
);

-- FACT TABLE
CREATE TABLE fact_sales (
    sales_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    region_id INT,
    date_id INT,
    sales DECIMAL(10,2),
    quantity INT,
    profit DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES dim_customer(customer_id),
    FOREIGN KEY (product_id) REFERENCES dim_product(product_id),
    FOREIGN KEY (region_id) REFERENCES dim_region(region_id),
    FOREIGN KEY (date_id) REFERENCES dim_date(date_id)
);

-- INDEXES
CREATE INDEX idx_customer ON fact_sales(customer_id);
CREATE INDEX idx_product ON fact_sales(product_id);
CREATE INDEX idx_region ON fact_sales(region_id);
CREATE INDEX idx_date ON fact_sales(date_id);
