# Healthcare Medallion Architecture using Azure Databricks

## Project Overview

This project demonstrates an end-to-end Healthcare Data Engineering pipeline built using Azure Databricks and the Medallion Architecture. The pipeline processes raw healthcare datasets, transforms them into clean and analytics-ready data, and visualizes the results in Power BI.

The project follows the Bronze, Silver, and Gold architecture to improve data quality, simplify analytics, and support business reporting.

---

## Problem Statement

Healthcare organizations collect data from multiple sources such as patients, doctors, appointments, billing, and treatments. Raw data often contains missing values, duplicate records, and inconsistent formats, making analysis difficult.

The goal of this project is to build a scalable data pipeline that transforms raw healthcare data into reliable datasets for reporting and dashboard creation.

---

## Project Objectives

- Build an end-to-end Azure Data Engineering pipeline.
- Store healthcare data in Azure Data Lake Storage Gen2.
- Implement the Medallion Architecture (Bronze, Silver, Gold).
- Process and transform data using PySpark in Azure Databricks.
- Create Fact and Dimension tables for reporting.
- Connect Databricks SQL Warehouse with Power BI.
- Build an interactive Healthcare Analytics Dashboard.

---

## Dataset

The project uses the following healthcare datasets:

- Patients
- Doctors
- Appointments
- Billing
- Treatments

These datasets are stored as CSV files and ingested into Azure Data Lake Storage Gen2.

---

## Architecture

```text
CSV Files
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

## Medallion Architecture

### Bronze Layer

- Stores raw CSV files
- Converts raw data into Delta format
- No transformations

### Silver Layer

- Removes duplicate records
- Handles missing values
- Standardizes data
- Performs data quality checks

### Gold Layer

- Creates analytics-ready datasets
- Builds Fact and Dimension tables
- Optimized for Power BI reporting

---

## Technologies Used

- Azure Data Lake Storage Gen2
- Azure Databricks
- PySpark
- Delta Lake
- SQL
- Databricks SQL Warehouse
- Power BI
- GitHub

---

## Project Workflow

1. Upload healthcare datasets to Azure Data Lake Storage Gen2.
2. Read raw data using Azure Databricks.
3. Store raw data in the Bronze layer.
4. Clean and transform data in the Silver layer.
5. Create Fact and Dimension tables in the Gold layer.
6. Register Gold tables in Databricks SQL Warehouse.
7. Connect Power BI to Databricks.
8. Build an interactive dashboard using DAX measures and visualizations.

---

## Key Deliverables

- Azure Data Lake Storage integration
- Databricks notebooks
- Bronze, Silver, and Gold Delta tables
- Fact and Dimension data model
- SQL scripts
- Power BI Dashboard
- Project documentation
- GitHub repository

---

## Learning Outcomes

Through this project, I gained practical experience in:

- Azure Data Engineering
- PySpark transformations
- Delta Lake
- Medallion Architecture
- Data Modeling
- SQL
- Power BI Dashboard Development
- End-to-End ETL Pipeline Design

---

## Future Enhancements

- Implement incremental data loading.
- Automate pipeline execution using Azure Data Factory.
- Add data quality monitoring.
- Integrate CI/CD for deployment.
- Expand dashboard with advanced healthcare KPIs.

---

## Author

**Sanni Kumar**

Data Engineering Intern – Celebal Technologies

B.Tech Computer Science Engineering

Jodhpur Institute of Engineering and Technology (JIET)