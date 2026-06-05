# World Layoffs Data Cleaning & Exploratory Data Analysis using SQL

## Project Overview

This project demonstrates an end-to-end SQL data cleaning and exploratory data analysis workflow using the World Layoffs dataset from Kaggle.

The objective was to transform raw layoff data into a clean, analysis-ready dataset and extract meaningful business insights using MySQL.

The project follows a professional data analytics workflow including:

* Data Import
* Data Quality Assessment
* Duplicate Removal
* Data Standardization
* Missing Value Handling
* Data Validation
* Exploratory Data Analysis (EDA)

---

## Dataset

Source: Kaggle World Layoffs Dataset

The dataset contains information about company layoffs across different industries, countries, funding stages, and time periods.

Key columns include:

* Company
* Location
* Industry
* Total Laid Off
* Percentage Laid Off
* Date
* Stage
* Country
* Funds Raised (Millions)

---

## Tools Used

* MySQL Workbench
* SQL (MySQL)
* GitHub

---

## Project Structure

world-layoffs-sql-project/

├── datasets/
│   └── layoffs.csv

├── sql/
│   ├── 01_database_setup.sql
│   ├── 02_data_cleaning.sql
│   ├── 03_data_validation.sql
│   └── 04_eda.sql

├── screenshots/

└── README.md

---

## Data Cleaning Steps

### 1. Created Staging Tables

A staging table was created to preserve the original dataset and perform cleaning operations safely.

### 2. Removed Duplicate Records

Used ROW_NUMBER() window function to identify and remove duplicate entries.

### 3. Standardized Data

* Trimmed company names
* Standardized industry values
* Standardized country names
* Removed formatting inconsistencies

### 4. Handled Missing Values

* Converted blank values to NULL
* Populated missing industry values where possible
* Removed records containing no useful layoff information

### 5. Converted Data Types

* Converted date fields into SQL DATE format

### 6. Validated Data Quality

* Verified duplicate removal
* Checked remaining null values
* Validated standardized categories
* Verified date conversion

---

## Exploratory Data Analysis

The following business questions were answered:

### Company Analysis

* Which companies laid off the most employees?
* Which companies experienced 100% layoffs?

### Industry Analysis

* Which industries were most affected by layoffs?

### Geographic Analysis

* Which countries experienced the highest layoffs?

### Time Series Analysis

* Layoffs by year
* Monthly layoff trends
* Rolling cumulative layoffs

### Startup Analysis

* Layoffs by funding stage

---

## SQL Concepts Demonstrated

* Data Cleaning
* Data Validation
* Aggregate Functions
* GROUP BY
* ORDER BY
* Common Table Expressions (CTEs)
* Window Functions
* ROW_NUMBER()
* DENSE_RANK()
* Date Functions
* String Functions
* Joins
* Data Transformation

---

## Key Skills Demonstrated

* SQL Data Cleaning
* Data Quality Assessment
* Data Validation
* Exploratory Data Analysis
* Business Insight Generation
* Relational Database Management
* Query Optimization Fundamentals

---

## Learning Outcomes

Through this project, I gained hands-on experience in building a real-world SQL data analytics workflow from raw data ingestion to business insight generation.

The project strengthened my understanding of:

* Professional data cleaning practices
* Window functions
* SQL-based analytical thinking
* Data validation techniques
* Portfolio-ready project documentation
