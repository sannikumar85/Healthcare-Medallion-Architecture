# Power BI Dashboard

## Overview

The Power BI dashboard is connected to the Gold layer tables stored in Databricks SQL Warehouse. It provides an interactive view of healthcare data using KPI cards, charts, and slicers.

The dashboard is designed to help users analyze appointments, billing, patients, doctors, and treatments in one place.

---

# Data Source

The dashboard is connected to Azure Databricks SQL Warehouse.

Tables used:

- fact_appointments
- dim_patients
- dim_doctors
- billing
- treatments
- appointments

---

# Dashboard KPIs

The following KPI cards are displayed on the dashboard:

- Total Patients
- Total Doctors
- Total Appointments
- Total Revenue
- Total Treatments
- Average Bill

---

# Dashboard Visuals

### 1. Appointments by Doctor

Visual Type:

- Clustered Bar Chart

Purpose:

Shows the number of appointments handled by each doctor.

---

### 2. Revenue by Payment Method

Visual Type:

- Donut Chart

Purpose:

Displays revenue generated through different payment methods.

---

### 3. Appointment Trend

Visual Type:

- Line Chart

Purpose:

Shows appointment trends over time.

---

### 4. Treatment Analysis

Visual Type:

- Column Chart

Purpose:

Displays treatment-wise cost and distribution.

---

### 5. Patient Distribution

Visual Type:

- Pie Chart

Purpose:

Shows patient distribution by gender.

---

# Dashboard Filters

The dashboard includes interactive slicers for:

- Appointment Date
- Doctor
- Payment Method
- Treatment Type

These filters allow users to explore data dynamically.

---

# DAX Measures Used

The dashboard uses the following DAX measures:

```DAX
Total Patients =
COUNTROWS(dim_patients)

Total Doctors =
COUNTROWS(dim_doctors)

Total Appointments =
COUNTROWS(fact_appointments)

Total Treatments =
COUNTROWS(treatments)

Total Revenue =
SUM(billing[amount])

Average Bill =
AVERAGE(billing[amount])
```

---

# Dashboard Preview

Add the dashboard screenshot below.

```text
powerbi/dashboard.png
```

Markdown image:

```md
![Power BI Dashboard](../powerbi/dashboard.png)
```

---

# Dashboard Benefits

- Interactive filtering
- Easy healthcare data analysis
- Real-time reporting from Databricks
- Business-friendly visualizations
- KPI monitoring

---

# Conclusion

The Power BI dashboard provides a simple and interactive way to analyze healthcare data. It connects directly to the Gold layer in Databricks SQL Warehouse and presents important KPIs and charts that support reporting and business analysis.