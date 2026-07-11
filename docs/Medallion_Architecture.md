# Medallion Architecture

## Overview

The Medallion Architecture is a modern data engineering design pattern used to organize data into multiple layers. Each layer has a specific purpose and helps improve data quality, maintainability, and performance.

This project follows the Bronze, Silver, and Gold architecture using Azure Data Lake Storage Gen2, Azure Databricks, Delta Lake, and Power BI.

---

# Why Medallion Architecture?

The Medallion Architecture helps to:

- Keep raw data unchanged
- Improve data quality step by step
- Separate raw, cleaned, and business-ready data
- Simplify debugging and maintenance
- Support scalable analytics and reporting

---

# Architecture Flow

```
Healthcare CSV Files
        │
        ▼
Azure Data Lake Storage Gen2
        │
        ▼
Azure Databricks
        │
        ▼
Bronze Layer
        │
        ▼
Silver Layer
        │
        ▼
Gold Layer
        │
        ▼
Databricks SQL Warehouse
        │
        ▼
Power BI Dashboard
```

---

# Bronze Layer

## Purpose

The Bronze layer stores the original source data exactly as it is received.

No transformations are applied in this layer.

## Input

- patients.csv
- doctors.csv
- appointments.csv
- billing.csv
- treatments.csv

## Processing

- Read CSV files
- Store data as Delta Tables
- Preserve original records

## Output

```
bronze_patients
bronze_doctors
bronze_appointments
bronze_billing
bronze_treatments
```

---

# Silver Layer

## Purpose

The Silver layer improves data quality.

Raw data is cleaned and standardized before further processing.

## Processing

- Remove duplicate records
- Handle missing values
- Standardize column names
- Convert data types
- Validate records
- Create derived columns where required

## Output

```
patients
doctors
appointments
billing
treatments
```

These tables are clean and ready for business transformations.

---

# Gold Layer

## Purpose

The Gold layer contains business-ready datasets for reporting and analytics.

## Processing

- Create Fact Table
- Create Dimension Tables
- Apply business logic
- Optimize for Power BI

## Output

### Dimension Tables

```
dim_patients

dim_doctors
```

### Fact Table

```
fact_appointments
```

---

# Data Model

```
                  dim_patients
                       │
                       │
                       ▼
              fact_appointments
                ▲            ▲
                │            │
        dim_doctors      billing
                              │
                              ▼
                         treatments
```

---

# Benefits of Each Layer

| Layer | Purpose | Output |
|--------|---------|--------|
| Bronze | Store raw data | Raw Delta Tables |
| Silver | Clean and validate data | Standardized Tables |
| Gold | Business-ready data | Fact & Dimension Tables |

---

# Project Workflow

### Step 1

Upload healthcare CSV files to Azure Data Lake Storage Gen2.

↓

### Step 2

Run the ingestion notebook to create Bronze Delta tables.

↓

### Step 3

Run the Silver notebooks to clean and validate the data.

↓

### Step 4

Create Fact and Dimension tables in the Gold layer.

↓

### Step 5

Register Gold tables in Databricks SQL Warehouse.

↓

### Step 6

Connect Power BI to Databricks SQL Warehouse.

↓

### Step 7

Build an interactive Healthcare Dashboard.

---

# Expected Results

After executing all notebooks successfully, the project should contain:

## Bronze

- Raw Delta Tables

## Silver

- Clean Healthcare Tables

## Gold

- Fact Table
- Dimension Tables

## SQL Warehouse

- Registered Gold Tables

## Power BI

- KPI Cards
- Interactive Charts
- Dashboard Filters

---

# Technologies Used

- Azure Data Lake Storage Gen2
- Azure Databricks
- PySpark
- Delta Lake
- SQL
- Databricks SQL Warehouse
- Power BI Desktop
- GitHub

---

# Summary

The Medallion Architecture provides a structured approach for processing healthcare data. Raw files are stored in the Bronze layer, cleaned in the Silver layer, and transformed into business-ready Fact and Dimension tables in the Gold layer. These Gold tables are then connected to Databricks SQL Warehouse and visualized in Power BI to support reporting and business analysis.