from datetime import datetime
from airflow import DAG
from airflow.operators.bash import BashOperator

SQL_DIR = "/opt/airflow/sql"
RUNNER = "python /opt/airflow/src/run_sql.py"

with DAG(
    dag_id="german_labor_pipeline",
    start_date=datetime(2026, 1, 1),
    schedule="@daily",
    catchup=False,
) as dag:

    create_tables = BashOperator(
        task_id="create_tables",
        bash_command=(
            f"{RUNNER} {SQL_DIR}/01_create_dims.sql && "
            f"{RUNNER} {SQL_DIR}/02_create_facts.sql"
        ),
    )

load_raw = BashOperator(
        task_id="load_raw",
        bash_command="python /opt/airflow/src/load_raw_postgres.py",
    )
      

load_dims = BashOperator(
        task_id="load_dimensions",
        bash_command=(
            f"{RUNNER} {SQL_DIR}/load_dim_time.sql && "
            f"{RUNNER} {SQL_DIR}/load_dim_geo.sql && "
            f"{RUNNER} {SQL_DIR}/load_dim_demo.sql && "
            f"{RUNNER} {SQL_DIR}/load_dim_item.sql && "
            f"{RUNNER} {SQL_DIR}/load_dim_metric.sql"
        ),
    )

load_facts = BashOperator(
        task_id="load_facts",
        bash_command=(
            f"{RUNNER} {SQL_DIR}/fact_employment.sql && "
            f"{RUNNER} {SQL_DIR}/fact.unemployment.sql && "
            f"{RUNNER} {SQL_DIR}/fact.income.sql"
        ),
    )

create_tables >> load_raw >> load_dims >> load_facts