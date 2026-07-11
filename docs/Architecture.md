# Project Architecture

## Overview

This project implements an end-to-end Healthcare Data Engineering pipeline using the Medallion Architecture on Azure Databricks.

The pipeline reads healthcare CSV files from Azure Data Lake Storage Gen2 (ADLS), processes them through the Bronze, Silver, and Gold layers, stores the final data in Delta tables, and connects the Gold layer to Power BI for dashboard creation.

---

## Architecture Flow

```text
Healthcare CSV Files
        │
        ▼
Azure Data Lake Storage Gen2
        │
        ▼
Azure Databricks Workspace
        │
        ▼
Bronze Layer (Raw Delta Tables)
        │
        ▼
Silver Layer (Clean & Validated Data)
        │
        ▼
Gold Layer (Fact & Dimension Tables)
        │
        ▼
Databricks SQL Warehouse
        │
        ▼
Power BI Dashboard
```

---

## Components Used

| Component | Purpose |
|-----------|---------|
| CSV Files | Source healthcare datasets |
| Azure Data Lake Storage Gen2 | Store raw and processed data |
| Azure Databricks | Process and transform data using PySpark |
| Bronze Layer | Store raw data in Delta format |
| Silver Layer | Clean, validate, and standardize data |
| Gold Layer | Create analytics-ready Fact and Dimension tables |
| Databricks SQL Warehouse | Query Gold layer data |
| Power BI | Build interactive dashboards |

---

## Data Flow

### Step 1 – Data Ingestion

Healthcare datasets are uploaded to Azure Data Lake Storage Gen2.

Files include:

- Patients
- Doctors
- Appointments
- Billing
- Treatments

---

### Step 2 – Bronze Layer

The raw CSV files are loaded into Delta tables without any transformations.

Purpose:

- Preserve original data
- Maintain historical records

---

### Step 3 – Silver Layer

The Bronze data is cleaned and standardized.

Operations performed:

- Remove duplicate records
- Handle missing values
- Standardize column names
- Convert data types
- Perform data quality validation

---

### Step 4 – Gold Layer

Business-ready tables are created.

Dimension Tables

- dim_patients
- dim_doctors

Fact Table

- fact_appointments

These tables are optimized for reporting and analytics.

---

### Step 5 – SQL Warehouse

The Gold tables are registered in Databricks SQL Warehouse.

This allows Power BI to query the data directly.

---

### Step 6 – Power BI Dashboard

Power BI connects to the SQL Warehouse and displays:

- Total Patients
- Total Doctors
- Total Appointments
- Total Revenue
- Total Treatments
- Interactive charts and filters

---

## Architecture Diagram

> Insert the image below.

```
diagrams/architecture.png
```

---

## Benefits of this Architecture

- Easy to maintain
- Scalable for large datasets
- Improved data quality
- Faster reporting
- Supports business analytics
- Follows the Medallion Architecture design pattern

---

## Summary

This architecture separates raw, cleaned, and business-ready data into different layers. The final Gold layer is connected to Databricks SQL Warehouse and Power BI, providing a reliable and scalable analytics solution for healthcare reporting.