# Healthcare Medallion Architecture

![Cover image](output/screenshort/cover_image.png)

> End-to-end healthcare data engineering project built on **Azure Data Lake Storage Gen2**, **Azure Databricks**, **Delta Lake**, **Databricks SQL Warehouse**, and **Power BI**.

This repository shows how raw healthcare CSV files are ingested, standardized, modeled into a star schema, and visualized through a clean Power BI dashboard. It is intentionally notebook-driven so the whole journey can be followed step by step.

<p align="center">
	<a href="#project-at-a-glance">Project at a glance</a> •
	<a href="#architecture-story">Architecture story</a> •
	<a href="#visual-tour">Visual tour</a> •
	<a href="#notebooks-map">Notebooks map</a> •
	<a href="#how-to-run">How to run</a>
</p>

---

## Project at a glance

| What | Details |
|---|---|
| Domain | Healthcare analytics and reporting |
| Platform | Azure Data Lake Storage Gen2 + Azure Databricks |
| Storage format | Delta Lake |
| Serving layer | Databricks SQL Warehouse |
| Visualization | Power BI |
| Core pattern | Medallion Architecture |
| Source files | Patients, Doctors, Appointments, Billing, Treatments |
| Final model | Star schema with fact and dimension tables |

### What makes this project worth a look

- Raw-to-curated pipeline from landing to dashboard.
- Metadata-driven ingestion and audit logging.
- Incremental load and SCD Type 2 framework support.
- Reporting-ready Gold layer for BI consumption.
- A screenshot-rich repo so the build can be reviewed visually, not just read like a tax form.

---

## Architecture story

![Project architecture](diagrams/architecture.png)

```mermaid
flowchart TB
		A[CSV files\nPatients • Doctors • Billing • Treatments • Appointments] --> B[ADLS Gen2\nLanding / Bronze / Silver / Gold / Metadata / Audit]
		B --> C[Azure Databricks Workspace]
		C --> D[Bronze Layer\nRaw Delta]
		D --> E[Silver Layer\nCleaned Delta]
		E --> F[Gold Layer\nStar schema]
		F --> G[Databricks SQL Warehouse]
		G --> H[Power BI Dashboard]
```

### Why the layers matter

The architecture is designed to keep the data journey simple and trustworthy:

- **Bronze** preserves the raw source as-is.
- **Silver** removes noise and inconsistencies.
- **Gold** turns business logic into analytics-ready tables.
- **SQL Warehouse** serves the curated data efficiently.
- **Power BI** turns the final model into decisions and dashboards.

### Flow diagrams

<table>
	<tr>
		<td align="center" width="50%">
			<img src="diagrams/project_workflow.png" alt="Project workflow" />
			<br /><b>Project workflow</b>
		</td>
		<td align="center" width="50%">
			<img src="diagrams/medallion_flow.png" alt="Medallion flow" />
			<br /><b>Medallion layers</b>
		</td>
	</tr>
	<tr>
		<td colspan="2" align="center">
			<img src="diagrams/data_model.png" alt="Data model" width="70%" />
			<br /><b>Healthcare star schema</b>
		</td>
	</tr>
</table>

---

## Data sources

The project uses five healthcare CSV files:

- `patients.csv`
- `doctors.csv`
- `appointments.csv`
- `billing.csv`
- `treatments.csv`

These files are loaded into ADLS Gen2 and then processed through the notebook pipeline.

---

## Medallion layers

### Bronze layer

The Bronze layer is the raw landing zone.

- Stores source files in Delta format.
- Preserves original records.
- Acts as the trusted source for downstream processing.

### Silver layer

The Silver layer is where the data gets cleaned and normalized.

- Removes duplicate records.
- Handles missing values.
- Standardizes columns and formats.
- Applies validation and quality checks.

### Gold layer

The Gold layer is the business-ready reporting layer.

- Builds fact and dimension structures.
- Creates summary tables for KPI reporting.
- Optimizes the model for Power BI and SQL Warehouse querying.

### Serving layer

- Gold tables are registered in **Databricks SQL Warehouse**.
- Power BI connects to the warehouse and reads the curated tables.

---

## Visual tour

The screenshots in `output/screenshort/` are arranged like a story: setup, ingestion, transformation, analytics, and delivery. Use the expandable sections below to keep the README readable while still keeping the evidence close at hand.

<details>
<summary><strong>Azure setup and data landing</strong></summary>

<p align="center">
	<img src="output/screenshort/02_Resource_Group.png" alt="Resource group" width="48%" />
	<img src="output/screenshort/03_Storage_Account.png" alt="Storage account" width="48%" />
</p>

<p align="center">
	<img src="output/screenshort/04_ADLS_Containers.png" alt="ADLS containers" width="48%" />
	<img src="output/screenshort/05_Landing_Files.png" alt="Landing files" width="48%" />
</p>

</details>

<details>
<summary><strong>Databricks workspace and notebook execution</strong></summary>

<p align="center">
	<img src="output/screenshort/11_Databricks_Service_Overview.png" alt="Databricks service overview" width="48%" />
	<img src="output/screenshort/12_Databricks_Workspace.png" alt="Databricks workspace" width="48%" />
</p>

<p align="center">
	<img src="output/screenshort/13_Compute_Cluster.png" alt="Compute cluster" width="48%" />
	<img src="output/screenshort/14_ADLS_Connection_Notebook.png" alt="ADLS connection notebook" width="48%" />
</p>

<p align="center">
	<img src="output/screenshort/17_Bronze_Delta_Output.png" alt="Bronze output" width="32%" />
	<img src="output/screenshort/19_Silver_Delta_Output.png" alt="Silver output" width="32%" />
	<img src="output/screenshort/21_Gold_Delta_Output.png" alt="Gold output" width="32%" />
</p>

</details>

<details>
<summary><strong>Metadata, audit, quality, and orchestration</strong></summary>

<p align="center">
	<img src="output/screenshort/22_Metadata_Driven_Ingestion.png" alt="Metadata ingestion" width="48%" />
	<img src="output/screenshort/23_Metadata_Configuration.png" alt="Metadata configuration" width="48%" />
</p>

<p align="center">
	<img src="output/screenshort/24_Audit_Log_Setup.png" alt="Audit log setup" width="32%" />
	<img src="output/screenshort/25_Data_Quality_Framework.png" alt="Data quality framework" width="32%" />
	<img src="output/screenshort/26_Pipeline_State.png" alt="Pipeline state" width="32%" />
</p>

<p align="center">
	<img src="output/screenshort/27_Incremental_Load_Framework.png" alt="Incremental load" width="32%" />
	<img src="output/screenshort/28_SCD_Type2_Framework.png" alt="SCD Type 2" width="32%" />
	<img src="output/screenshort/33_Orchestration_Pipeline.png" alt="Orchestration pipeline" width="32%" />
</p>

</details>

<details>
<summary><strong>Analytics and dashboard delivery</strong></summary>

<p align="center">
	<img src="output/screenshort/34_End_to_End_Project_Execution.png" alt="End-to-end execution" width="48%" />
	<img src="output/screenshort/35_SQL_Warehouse.png" alt="SQL warehouse" width="48%" />
</p>

<p align="center">
	<img src="output/screenshort/39_PowerBI_Data_Load.png" alt="Power BI data load" width="48%" />
	<img src="output/screenshort/40_PowerBI_Model_View.png" alt="Power BI model view" width="48%" />
</p>

<p align="center">
	<img src="powerbi/dashboard.png" alt="Power BI dashboard" width="85%" />
</p>

</details>

---

## Notebooks map

The notebooks are ordered to match the actual project journey, from storage setup through final analytics.

| Notebook | Purpose |
|---|---|
| `01_ADLS_Connection.ipynb` | Configure ADLS Gen2 authentication and paths |
| `02_Bronze_Layer.ipynb` | Load raw files into Bronze Delta tables |
| `03_Silver_Layer.ipynb` | Clean and standardize the Bronze data |
| `04_Gold_Layer.ipynb` | Build Gold outputs and reporting tables |
| `05_Analysis.ipynb` | Explore Gold data and validate the final model |
| `06_SQL_Analytics.ipynb` | Run SQL analysis on curated tables |
| `07_Project_Summary.ipynb` | Summarize the project output and results |
| `08_Metadata_Driven_Ingestion.ipynb` | Ingest based on metadata configuration |
| `09_Metadata_Configuration.ipynb` | Define source and target metadata |
| `10_Audit_Log_Setup.ipynb` | Build audit log structure |
| `11_Data_Quality_Framework.ipynb` | Apply data quality checks |
| `12_Pipeline_State.ipynb` | Track pipeline execution state |
| `13_Incremental_Load_Framework.ipynb` | Manage incremental loads |
| `14_SCD_Type2_Framework.ipynb` | Demonstrate SCD Type 2 handling |
| `15_Fact_Table_Load.ipynb` | Build the fact table |
| `16_Dimension_Tables.ipynb` | Build the dimension tables |
| `17_Metadata_Driven_Pipeline.ipynb` | Run the metadata-driven pipeline |
| `18_Logging_Framework.ipynb` | Capture structured logs |
| `19_Orchestration_Pipeline.ipynb` | Orchestrate the end-to-end flow |
| `20_End_to_End_Project_Execution.ipynb` | Show final execution summary |

### What the final execution shows

- Source files processed successfully.
- Bronze, Silver, and Gold layers created.
- Audit and pipeline state frameworks enabled.
- End-to-end project run completed successfully.

---

## SQL assets

The `sql/` folder contains supporting scripts for validation and reporting:

- `01_create_database.sql` — project database creation.
- `02_create_tables.sql` — table inspection and validation.
- `03_validation_queries.sql` — row-count and null-check validation.
- `04_analytics_queries.sql` — reserved for additional analytics.
- `05_dashboard_queries.sql` — dashboard extraction queries.
- `06_views.sql` — reusable reporting views.
- `07_stored_procedures.sql` — procedure-style analytical queries.

These scripts complement the notebooks and make the final curated layer easy to query.

---

## Dashboard

The Power BI dashboard is built on top of the Gold layer and the SQL Warehouse.

### KPI cards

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

The DAX definitions are stored in `powerbi/dax_measures.txt`.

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

### Folder guide

- `docs/` — written explanations and project documentation.
- `diagrams/` — architecture, workflow, and model visuals.
- `notebooks/` — the Databricks implementation.
- `sql/` — validation and analytics SQL.
- `powerbi/` — Power BI assets and measures.
- `output/screenshort/` — evidence screenshots from Azure, Databricks, and Power BI.
- `src/` — utility and helper Python modules.

---

## How to run

### Prerequisites

- Azure Subscription
- Azure Data Lake Storage Gen2
- Azure Databricks Workspace
- Databricks Cluster
- Databricks SQL Warehouse
- Power BI Desktop
- Git and GitHub

### Install dependencies

```bash
pip install -r requirements.txt
```

### Recommended execution order

1. Run `01_ADLS_Connection.ipynb` to configure storage access.
2. Run `02_Bronze_Layer.ipynb` to ingest raw CSV files.
3. Run `03_Silver_Layer.ipynb` to clean and standardize data.
4. Run `04_Gold_Layer.ipynb` to create analytics-ready tables.
5. Execute the remaining notebooks for metadata, quality, logging, SCD Type 2, orchestration, and summary.
6. Query the Gold layer through Databricks SQL Warehouse.
7. Connect Power BI and build or refresh the dashboard.

### Validation checklist

- Bronze layer exists for each source dataset.
- Silver layer is deduplicated and standardized.
- Gold tables are ready for BI reporting.
- SQL Warehouse is able to query the curated data.
- Power BI dashboard loads the expected measures and visuals.

---

## Project highlights

- Notebook-first Azure Databricks implementation.
- Clean medallion architecture from raw to curated data.
- Metadata-driven ingestion and audit logging.
- Incremental load and SCD Type 2 framework support.
- Star-schema model built for reporting.
- Strong visual documentation using diagrams and screenshots.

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

- The README is designed to be both readable and visually useful on GitHub.
- Expandable screenshot sections keep the page lighter while still documenting the full project.
- The project is centered around Azure Databricks and Power BI, so most implementation details live in notebooks rather than Python app code.
