# Healthcare Medallion Architecture

![Cover image](output/screenshort/cover_image.png)

End-to-end healthcare data engineering project built on **Azure Data Lake Storage Gen2**, **Azure Databricks**, **Delta Lake**, **Databricks SQL Warehouse**, and **Power BI**.

This repository demonstrates how raw healthcare CSV files are ingested, standardized, modeled into a star schema, and visualized through an interactive analytics dashboard.

---

## Quick links

- [Project overview](#project-overview)
- [Architecture](#architecture)
- [Medallion layers](#medallion-layers)
- [Data model](#data-model)
- [Repository structure](#repository-structure)
- [Notebooks](#notebooks)
- [SQL assets](#sql-assets)
- [Screenshots](#screenshots)
- [Setup and execution](#setup-and-execution)
- [Dashboard](#dashboard)
- [Future enhancements](#future-enhancements)

---

## Project overview

Healthcare organizations typically manage patients, doctors, appointments, billing, and treatments in separate systems. Raw files often contain duplicates, inconsistent formats, and incomplete records, which makes analytics difficult.

This project solves that problem by implementing a **Medallion Architecture** pipeline:

1. **Bronze** stores raw source data in Delta format.
2. **Silver** cleans, validates, and standardizes the records.
3. **Gold** creates analytics-ready fact and dimension tables.
4. **Databricks SQL Warehouse** serves curated tables to Power BI.
5. **Power BI** presents the final healthcare dashboard.

The implementation is notebook-driven and organized for learning, documentation, and reproducibility.

---

## Architecture

![Project architecture](diagrams/architecture.png)

```mermaid
flowchart TB
		A[CSV source files\nPatients • Doctors • Billing • Treatments • Appointments] --> B[ADLS Gen2\nLanding / Bronze / Silver / Gold / Metadata / Audit]
		B --> C[Azure Databricks Workspace]
		C --> D[Bronze Layer\nRaw Delta]
		D --> E[Silver Layer\nCleaned Delta]
		E --> F[Gold Layer\nStar schema]
		F --> G[Databricks SQL Warehouse]
		G --> H[Power BI Dashboard]
```

### Project workflow

![Project workflow](diagrams/project_workflow.png)

### Medallion architecture

![Medallion flow](diagrams/medallion_flow.png)

### Data model

![Healthcare data model](diagrams/data_model.png)

---

## Medallion layers

### Bronze layer

- Lands the raw CSV files from the source system.
- Converts source data to Delta format.
- Preserves data exactly as received.

### Silver layer

- Removes duplicates.
- Handles missing values.
- Standardizes columns and formats.
- Applies validation and quality checks.

### Gold layer

- Builds business-ready reporting tables.
- Creates fact and dimension structures.
- Optimizes data for analytics and Power BI.

### Analytics serving

- Gold tables are registered in **Databricks SQL Warehouse**.
- Power BI connects directly to the warehouse for dashboards and KPIs.

---

## Data sources

The project works with five healthcare CSV sources:

- `patients.csv`
- `doctors.csv`
- `appointments.csv`
- `billing.csv`
- `treatments.csv`

The raw files are stored in ADLS Gen2 under the landing area and then processed through the medallion pipeline.

---

## Repository structure

```text
README.md
requirements.txt
config/
	project_config.yaml
data/
	raw/
		appointments.csv
		billing.csv
		doctors.csv
		patients.csv
		treatments.csv
diagrams/
	architecture.png
	data_model.png
	medallion_flow.png
	project_workflow.png
docs/
	Architecture.md
	Future_Enhancements.md
	Medallion_Architecture.md
	PowerBI_Dashboard.md
	Project_Overview.md
	Setup_Guide.md
notebooks/
	01_ADLS_Connection.ipynb
	02_Bronze_Layer.ipynb
	03_Silver_Layer.ipynb
	04_Gold_Layer.ipynb
	05_Analysis.ipynb
	06_SQL_Analytics.ipynb
	07_Project_Summary.ipynb
	08_Metadata_Driven_Ingestion.ipynb
	09_Metadata_Configuration.ipynb
	10_Audit_Log_Setup.ipynb
	11_Data_Quality_Framework.ipynb
	12_Pipeline_State.ipynb
	13_Incremental_Load_Framework.ipynb
	14_SCD_Type2_Framework.ipynb
	15_Fact_Table_Load.ipynb
	16_Dimension_Tables.ipynb
	17_Metadata_Driven_Pipeline.ipynb
	18_Logging_Framework.ipynb
	19_Orchestration_Pipeline.ipynb
	20_End_to_End_Project_Execution.ipynb
output/
	pdf/
	screenshort/
powerbi/
	dashboard.png
	dax_measures.txt
sql/
	01_create_database.sql
	02_create_tables.sql
	03_validation_queries.sql
	04_analytics_queries.sql
	05_dashboard_queries.sql
	06_views.sql
	07_stored_procedures.sql
src/
	helpers.py
	logger.py
	utilities.py
```

### What each top-level folder is for

- `docs/` — detailed written documentation for the project.
- `diagrams/` — architecture and data-flow diagrams.
- `notebooks/` — the Databricks notebook implementation.
- `sql/` — validation, analytics, dashboard, and view scripts.
- `powerbi/` — Power BI dashboard assets and DAX measures.
- `output/screenshort/` — exported screenshots from Azure, Databricks, and Power BI.
- `src/` — helper and logging utilities used by the project.

---

## Notebooks

The notebooks are arranged in a logical execution sequence:

| Notebook | Purpose |
|---|---|
| `01_ADLS_Connection.ipynb` | Configure Azure Data Lake connection and authentication |
| `02_Bronze_Layer.ipynb` | Load raw files into the Bronze Delta layer |
| `03_Silver_Layer.ipynb` | Clean and standardize data into the Silver layer |
| `04_Gold_Layer.ipynb` | Build Gold tables and reporting outputs |
| `05_Analysis.ipynb` | Exploratory analysis and validation |
| `06_SQL_Analytics.ipynb` | SQL-based analytics on curated tables |
| `07_Project_Summary.ipynb` | End-to-end summary and results |
| `08_Metadata_Driven_Ingestion.ipynb` | Metadata-driven file ingestion pipeline |
| `09_Metadata_Configuration.ipynb` | Metadata setup and configuration |
| `10_Audit_Log_Setup.ipynb` | Audit logging framework |
| `11_Data_Quality_Framework.ipynb` | Data quality rules and checks |
| `12_Pipeline_State.ipynb` | Pipeline state tracking |
| `13_Incremental_Load_Framework.ipynb` | Incremental load logic |
| `14_SCD_Type2_Framework.ipynb` | Slowly changing dimension type 2 logic |
| `15_Fact_Table_Load.ipynb` | Fact table creation and loading |
| `16_Dimension_Tables.ipynb` | Dimension table creation |
| `17_Metadata_Driven_Pipeline.ipynb` | Full metadata-driven pipeline orchestration |
| `18_Logging_Framework.ipynb` | Structured logging and traceability |
| `19_Orchestration_Pipeline.ipynb` | Orchestrated pipeline execution |
| `20_End_to_End_Project_Execution.ipynb` | Final end-to-end execution summary |

### Implementation proof

- The workspace contains the Databricks notebooks shown in the screenshots.
- The final execution notebook reports **SUCCESS** for the end-to-end project run.

---

## SQL assets

The `sql/` folder contains supporting SQL scripts for validation and reporting:

- `01_create_database.sql` — creates the project database.
- `02_create_tables.sql` — checks base and curated tables.
- `03_validation_queries.sql` — validates row counts and null checks.
- `04_analytics_queries.sql` — reserved for additional analytics queries.
- `05_dashboard_queries.sql` — powers KPI and dashboard extracts.
- `06_views.sql` — defines reusable reporting views.
- `07_stored_procedures.sql` — contains procedure-style analytical queries.

The SQL layer complements the notebooks and makes it easier to validate the curated dataset in Databricks SQL Warehouse.

---

## Screenshots

The `output/screenshort/` folder contains exported evidence from Azure, Databricks, and the dashboard build.

### Azure and storage setup

![Resource group](output/screenshort/02_Resource_Group.png)

![Storage account](output/screenshort/03_Storage_Account.png)

![ADLS containers](output/screenshort/04_ADLS_Containers.png)

![Landing files](output/screenshort/05_Landing_Files.png)

### Databricks setup and processing

![Databricks service overview](output/screenshort/11_Databricks_Service_Overview.png)

![Databricks workspace](output/screenshort/12_Databricks_Workspace.png)

![Compute cluster](output/screenshort/13_Compute_Cluster.png)

![Bronze layer output](output/screenshort/17_Bronze_Delta_Output.png)

![Silver layer output](output/screenshort/19_Silver_Delta_Output.png)

![Gold layer output](output/screenshort/21_Gold_Delta_Output.png)

### Metadata, audit, and pipeline control

![Metadata ingestion](output/screenshort/22_Metadata_Driven_Ingestion.png)

![Metadata configuration](output/screenshort/23_Metadata_Configuration.png)

![Audit log setup](output/screenshort/24_Audit_Log_Setup.png)

![Data quality framework](output/screenshort/25_Data_Quality_Framework.png)

![Pipeline state](output/screenshort/26_Pipeline_State.png)

![Incremental load framework](output/screenshort/27_Incremental_Load_Framework.png)

![SCD Type 2 framework](output/screenshort/28_SCD_Type2_Framework.png)

![Fact table load](output/screenshort/29_Fact_Table_Load.png)

![Dimension tables](output/screenshort/30_Dimension_Tables.png)

![Metadata-driven pipeline](output/screenshort/31_Metadata_Driven_Pipeline.png)

![Logging framework](output/screenshort/32_Logging_Framework.png)

![Orchestration pipeline](output/screenshort/33_Orchestration_Pipeline.png)

![End-to-end execution](output/screenshort/34_End_to_End_Project_Execution.png)

![SQL warehouse](output/screenshort/35_SQL_Warehouse.png)

![Pipeline timeline](output/screenshort/36_End_to_End_Pipeline_Timeline.png)

![Pipeline graph](output/screenshort/37_End_to_End_Pipeline_Graph.png)

![Pipeline status](output/screenshort/38_End_to_End_Pipeline_Status.png)

### Power BI integration

![Power BI data load](output/screenshort/39_PowerBI_Data_Load.png)

![Power BI model view](output/screenshort/40_PowerBI_Model_View.png)

![Dashboard preview](powerbi/dashboard.png)

---

## Dashboard

The final Power BI dashboard is built on top of the Gold tables and SQL Warehouse outputs.

### Key KPIs

- Total Patients
- Total Doctors
- Total Appointments
- Total Treatments
- Total Revenue
- Average Bill

### Common visuals

- Appointments by doctor
- Revenue by payment method
- Appointment trend over time
- Treatment analysis
- Patient distribution

### DAX measures

The dashboard measures are maintained in `powerbi/dax_measures.txt`.

---

## Setup and execution

### Prerequisites

- Azure Subscription
- Azure Data Lake Storage Gen2
- Azure Databricks Workspace
- Databricks Cluster
- Databricks SQL Warehouse
- Power BI Desktop
- Git and GitHub

### Install Python dependencies

```bash
pip install -r requirements.txt
```

### Run order

1. Configure storage and authentication in `01_ADLS_Connection.ipynb`.
2. Ingest source files into Bronze using `02_Bronze_Layer.ipynb`.
3. Clean and validate the data in `03_Silver_Layer.ipynb`.
4. Create curated Gold tables in `04_Gold_Layer.ipynb`.
5. Run the supporting notebooks for metadata, logging, quality, incremental load, SCD2, fact, dimension, orchestration, and summary.
6. Register and query the Gold layer through Databricks SQL Warehouse.
7. Load the data into Power BI and build the dashboard.

### Validation checklist

- Bronze tables are created for each source dataset.
- Silver tables are cleaned and standardized.
- Gold tables are available for analytics.
- SQL Warehouse is connected and queryable.
- Power BI reads the curated tables successfully.

---

## Project highlights

- Notebook-first Azure Databricks implementation.
- Raw-to-curated medallion workflow.
- Metadata-driven ingestion and auditing.
- Incremental load and SCD Type 2 framework support.
- Reporting-ready star schema for Power BI.
- End-to-end documentation and screenshots included in the repo.

---

## Future enhancements

Ideas captured in `docs/Future_Enhancements.md` include:

- Incremental and streaming ingestion improvements.
- Azure Data Factory orchestration.
- Stronger data quality monitoring.
- CI/CD automation.
- Unity Catalog governance.
- Expanded healthcare KPIs and predictive analytics.

---

## Author

**Sanni Kumar**  
Data Engineering Intern – Celebal Technologies  
B.Tech Computer Science Engineering, JIET

---

## Notes

- The repository includes detailed markdown documentation in `docs/` for deeper reading.
- The screenshots in `output/screenshort/` act as visual proof of the full pipeline setup and execution.
- The project is centered around Azure Databricks and Power BI, so most implementation details live in notebooks rather than Python application code.
