# German Labor & Income Analytics Pipeline

An end-to-end Data Engineering and Business Intelligence pipeline that ingests German labor market and income statistics from Eurostat, orchestrates transformations with Apache Airflow, models data into a Star Schema in PostgreSQL, runs in isolated Docker containers, and visualizes insights in Power BI.

## Architecture & Workflow

Eurostat Data -> Python Ingestion (src/) -> PostgreSQL Raw Tables -> Star Schema (Dims & Facts) -> Power BI Dashboard
Orchestrated by Apache Airflow (german_labor_dag) and containerized with Docker.

1. Create Schemas (create_tables): Initializes dimension and fact tables in PostgreSQL (01_create_dims.sql, 02_create_facts.sql).
2. Ingest & Load Raw Data (load_raw): Extracts employment, income, and unemployment datasets (ingest_*.py) and loads raw records into PostgreSQL (load_raw_postgres.py).
3. Populate Dimensions (load_dims): Transforms and loads demographic, geographic, item, metric, and time dimensions (load_dim_*.sql).
4. Build Fact Tables (load_facts): Populates analytical fact tables (fact_employment.sql, fact_income.sql, fact_unemployment.sql).
5. Visualize Insights: Connects Power BI (docs/German_Labor.pbix) to the modeled Star Schema to analyze trends across employment, unemployment, and income.

## Tech Stack

- Language: Python 3, SQL
- Orchestration: Apache Airflow (3.4.0)
- Database & Data Modeling: PostgreSQL (16), Dimensional Modeling (Star Schema)
- Containerization: Docker & Docker Compose
- BI & Visualization: Microsoft Power BI
- Version Control: Git & GitHub

## Repository Structure

german-labor-pipeline/
- dags/german_labor_dag.py (Airflow DAG: create_tables >> load_raw >> load_dims >> load_facts)
- src/ingest_employment.py (Employment data ingestion script)
- src/ingest_income.py (Income data ingestion script)
- src/ingest_unemployment.py (Unemployment data ingestion script)
- src/load_raw_postgres.py (Loads raw datasets into PostgreSQL)
- src/run_sql.py (Executes SQL transformation scripts)
- sql/01_create_dims.sql (Dimension tables DDL)
- sql/02_create_facts.sql (Fact tables DDL)
- sql/load_dim_demo.sql (Demographic dimension loader)
- sql/load_dim_geo.sql (Geographic dimension loader)
- sql/load_dim_item.sql (Item dimension loader)
- sql/load_dim_metric.sql (Metric dimension loader)
- sql/load_dim_time.sql (Time dimension loader)
- sql/fact_employment.sql (Employment fact loader)
- sql/fact_income.sql (Income fact loader)
- sql/fact_unemployment.sql (Unemployment fact loader)
- docs/German_Labor.pbix (Power BI report file)
- docs/Screenshot 2026-12-15 235441.png (Dashboard preview screenshot)
- docker-compose.yaml (Multi-container setup for Airflow & PostgreSQL)
- requirements.txt (Python dependencies)
- .gitignore (Excludes venv, .env, raw/processed data, and logs)

## How to Run Locally

1. Clone the repository:
   git clone [https://github.com/yolorayan2006-glitch/german-labor-pipeline.git](https://github.com/yolorayan2006-glitch/german-labor-pipeline.git)
   cd german-labor-pipeline

2. Configure environment variables:
   Create a .env file in the root directory with your PostgreSQL and Airflow credentials.

3. Start the containers:
   docker compose up -d

4. Trigger the pipeline:
   Open the Apache Airflow UI in your browser, enable german_labor_dag, and trigger a run.

5. View the dashboard:
   Open docs/German_Labor.pbix in Power BI Desktop to explore the visual report.

## Dashboard Preview

![German Labor Power BI Dashboard](docs/Screenshot%202026-12-15%20235441.png)