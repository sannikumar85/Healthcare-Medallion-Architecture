# Setup Guide

## Introduction

This guide explains how to set up and run the Healthcare Medallion Architecture project using Azure Data Lake Storage Gen2, Azure Databricks, Delta Lake, Databricks SQL Warehouse, and Power BI.

---

# Prerequisites

Before starting the project, make sure you have the following:

- Azure Subscription
- Azure Data Lake Storage Gen2
- Azure Databricks Workspace
- Azure App Registration
- Databricks Cluster
- Databricks SQL Warehouse
- Power BI Desktop
- Git
- GitHub Account

---

# Project Structure

```
Healthcare-Medallion-Architecture

├── datasets
├── notebooks
├── sql
├── powerbi
├── diagrams
├── screenshots
├── documentation
└── README.md
```

---

# Step 1 - Clone the Repository

```bash
git clone https://github.com/yourusername/Healthcare-Medallion-Architecture.git
```

Open the project folder.

---

# Step 2 - Upload Dataset

Upload the following CSV files to Azure Data Lake Storage Gen2.

- patients.csv
- doctors.csv
- appointments.csv
- billing.csv
- treatments.csv

Upload them inside the Raw container.

Example:

```
adls/
└── raw/
    ├── patients.csv
    ├── doctors.csv
    ├── appointments.csv
    ├── billing.csv
    └── treatments.csv
```

---

# Step 3 - Configure Azure Authentication

Create an Azure App Registration.

Collect the following details:

- Storage Account Name
- Tenant ID
- Client ID
- Client Secret

Use these values inside the Databricks configuration notebook.

Example:

```python
storage_account_name="your_storage"

client_id="xxxxxxxx"

tenant_id="xxxxxxxx"

client_secret="xxxxxxxx"
```

---

# Step 4 - Create Databricks Cluster

Create a cluster with:

- Runtime: Latest LTS Runtime
- Access Mode: Single User
- Worker Node: Standard_DS3_v2 (or similar)

Start the cluster before running notebooks.

---

# Step 5 - Run Databricks Notebooks

Run the notebooks in the following order.

```
01_Setup

↓

02_Data_Ingestion

↓

03_Bronze_Layer

↓

04_Silver_Layer

↓

05_Gold_Layer

↓

06_Metadata_Driven_Ingestion

↓

07_Dimension_Tables

↓

08_Fact_Table

↓

09_SQL_Registration

↓

10_PowerBI_Preparation
```

Run each notebook completely before moving to the next one.

---

# Step 6 - Verify Delta Tables

After execution, verify that all Gold tables are created.

Expected tables:

```
appointments

billing

patients

doctors

treatments

fact_appointments

dim_patients

dim_doctors
```

---

# Step 7 - Run SQL Scripts

Open Databricks SQL Editor.

Run the SQL files from the sql folder.

```
01_create_database.sql

02_create_tables.sql

03_validation_queries.sql

04_analytics_queries.sql

05_dashboard_queries.sql
```

Verify that all queries execute successfully.

---

# Step 8 - Connect Power BI

Open Power BI Desktop.

Connect using:

Home

↓

Get Data

↓

Azure Databricks

↓

Databricks SQL Warehouse

Load these tables:

- fact_appointments
- dim_patients
- dim_doctors
- billing
- treatments
- appointments

---

# Step 9 - Build Dashboard

Create the following KPI cards:

- Total Patients
- Total Doctors
- Total Appointments
- Total Revenue
- Total Treatments

Create charts for:

- Appointments by Doctor
- Revenue by Payment Method
- Appointment Trend
- Treatment Analysis

Add slicers:

- Date
- Doctor
- Payment Method

---

# Step 10 - Save the Dashboard

Save the Power BI project.

```
powerbi/

Healthcare_Dashboard.pbix
```

Also export one dashboard screenshot.

```
powerbi/

dashboard.png
```

---

# Final Output

After completing all steps, the project will contain:

- Azure Data Lake Storage
- Bronze Layer
- Silver Layer
- Gold Layer
- Delta Tables
- SQL Warehouse
- Power BI Dashboard
- SQL Scripts
- Documentation
- GitHub Repository

---

# Troubleshooting

### Authentication Error

Check:

- Client ID
- Tenant ID
- Client Secret

---

### Table Not Found

Run the Gold Layer notebook again and verify the tables.

---

### Power BI Connection Error

- Verify SQL Warehouse is running.
- Refresh the Power BI connection.

---

### Dashboard Not Updating

Click **Refresh** in Power BI after rerunning the Databricks notebooks.

---

# Project Completed

If all notebooks run successfully, SQL queries execute correctly, and the Power BI dashboard displays the expected KPIs and charts, the Healthcare Medallion Architecture project setup is complete.