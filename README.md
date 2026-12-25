# German Labor & Income Analytics Pipeline

An end-to-end Data Engineering and Business Intelligence pipeline that ingests German labor market and income statistics from Eurostat, orchestrates loading with Apache Airflow, transforms data into a Star Schema in PostgreSQL using **dbt Core**, runs in isolated Docker containers, and visualizes insights in Power BI.

## Architecture & Workflow

```
Eurostat API -> Python Ingestion (src/) -> PostgreSQL Raw Tables -> dbt Core (Star Schema & Tests) -> Power BI Dashboard
Orchestrated by Apache Airflow (german_labor_dag.py)
```

1. **Create Schemas (`create_tables`)**: Initializes raw/analytics structures in PostgreSQL.
2. **Ingest & Load Raw Data (`load_raw`)**: Extracts employment, income, and unemployment datasets (`ingest_*.py`) and loads raw records into PostgreSQL (`load_raw_postgres.py`).
3. **Transform & Test (`dbt`)**: Runs declarative SQL models in `german_labor_dbt` to build dimension and fact tables with automated data quality checks.
4. **Visualize Insights**: Connects Power BI (`docs/German_Labor.pbix`) to the modeled Star Schema to analyze trends across employment, unemployment, and income.

## Transformation Layer (dbt)

The transformation layer was migrated from procedural SQL scripts (`INSERT` / `ON CONFLICT`) to a declarative **dbt Core** project (`german_labor_dbt`) implementing a **Star Schema** in PostgreSQL:

- **Models (8 total)**: 5 dimension tables (`dim_demo`, `dim_geo`, `dim_item`, `dim_metric`, `dim_time`) and 3 fact tables (`fact_employment`, `fact_income`, `fact_unemployment`), materialized as tables using `SELECT` and `ROW_NUMBER()` surrogate keys.
- **Lineage & Dependencies**: Uses `source()` and `ref()` macros to resolve execution order automatically via `dbt run`.
- **Data Quality Testing**: Configured `schema.yml` with `unique`, `not_null`, and `relationships` checks — verified with `dbt test` (**23/23 passing**).

## Tech Stack

- **Language**: Python 3, SQL
- **Orchestration**: Apache Airflow (3.4.0)
- **Transformation & Data Quality**: dbt Core (Star Schema, `source()`/`ref()`, `dbt test`, `dbt docs`)
- **Database & Data Modeling**: PostgreSQL (16), Dimensional Modeling (Star Schema)
- **Containerization**: Docker & Docker Compose
- **BI & Visualization**: Microsoft Power BI
- **Version Control**: Git & GitHub

## Repository Structure

```text
german-labor-pipeline/
├── dags/
│   └── german_labor_dag.py       # Airflow DAG
├── src/
│   ├── ingest_employment.py      # Employment data ingestion script
│   ├── ingest_income.py          # Income data ingestion script
│   ├── ingest_unemployment.py    # Unemployment data ingestion script
│   ├── load_raw_postgres.py      # Loads raw datasets into PostgreSQL
│   └── run_sql.py                # Executes SQL scripts
├── german_labor_dbt/             # dbt Core transformation project
│   ├── models/
│   │   ├── dim_demo.sql
│   │   ├── dim_geo.sql
│   │   ├── dim_item.sql
│   │   ├── dim_metric.sql
│   │   ├── dim_time.sql
│   │   ├── fact_employment.sql
│   │   ├── fact_income.sql
│   │   ├── fact_unemployment.sql
│   │   ├── schema.yml            # Data quality tests
│   │   └── sources.yml           # Raw source definitions
│   └── dbt_project.yml
├── sql/                          # Legacy DDL/DML reference scripts
├── docs/                         # Power BI report & dashboard preview
└── docker-compose.yaml
```

## How to Run Locally

1. **Clone the repository**:
   ```bash
   git clone https://github.com/yolorayan2006-glitch/german-labor-pipeline.git
   cd german-labor-pipeline
   ```

2. **Configure environment variables**:
   Create a `.env` file in the root directory with your PostgreSQL and Airflow credentials.

3. **Start the containers**:
   ```bash
   docker compose up -d
   ```

4. **Trigger the ingestion pipeline**:
   Open the Apache Airflow UI in your browser, enable `german_labor_dag`, and trigger a run.

5. **Run dbt transformations and tests**:
   ```bash
   cd german_labor_dbt
   dbt run
   dbt test
   dbt docs generate
   ```

6. **View the dashboard**:
   Open `docs/German_Labor.pbix` in Power BI Desktop to explore the visual report.

## Dashboard Preview

![German Labor Power BI Dashboard](docs/Screenshot%202026-12-15%20235441.png)