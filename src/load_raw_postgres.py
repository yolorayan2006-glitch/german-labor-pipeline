import os
from pathlib import Path

import pandas as pd
from sqlalchemy import create_engine, text
from sqlalchemy.engine import URL


DB_NAME = "airflow"
DB_USER = os.getenv("DB_USER", "postgres")
DB_HOST = os.getenv("DB_HOST", "localhost")
DB_PORT = int(os.getenv("DB_PORT", "5432"))
DB_SCHEMA = None  # e.g. "raw"  (None = default schema)

RAW_DIR = Path(os.getenv("RAW_DIR", "/opt/airflow/data/raw"))


CSV_OPTIONS = {
    "sep": ",",
    "decimal": ".",
    "encoding": "utf-8",
}


FILES = {
    "unemployment_raw_DE.csv": "unemployment_raw",
    "income_raw_DE.csv": "income_raw",
    "employment_raw_DE.csv": "employment_raw",
}

IF_EXISTS = "replace"  


def get_engine():
    url = URL.create(
        "postgresql+psycopg2",
        username=DB_USER,
        password=os.environ["DB_PASSWORD"],
        host=DB_HOST,
        port=DB_PORT,
        database=DB_NAME,
    )
    return create_engine(url)


def load_csv_to_raw(engine, csv_filename, table_name, csv_options=None, if_exists=IF_EXISTS):
    path = RAW_DIR / csv_filename
    if not path.exists():
        raise FileNotFoundError(path)

    df = pd.read_csv(path, **(csv_options or CSV_OPTIONS))

    with engine.begin() as conn:  
        df.to_sql(
            table_name,
            conn,
            schema=DB_SCHEMA,
            if_exists=if_exists,
            index=False,
            chunksize=10_000,
        )
        full_name = f'"{DB_SCHEMA}"."{table_name}"' if DB_SCHEMA else f'"{table_name}"'
        count = conn.execute(text(f"SELECT count(*) FROM {full_name}")).scalar()

    if if_exists == "replace" and count != len(df):
        raise ValueError(f"{table_name}: DB has {count} rows, file has {len(df)}")

    print(f"LOADED {table_name}: {df.shape}")


def main():
    engine = get_engine()
    for csv_filename, table_name in FILES.items():
        load_csv_to_raw(engine, csv_filename, table_name)


if __name__ == "__main__":
    main()