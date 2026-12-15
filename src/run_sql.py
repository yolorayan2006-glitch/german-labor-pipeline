import os
import sys
from sqlalchemy import create_engine, text

db_host = os.environ.get("DB_HOST", "postgres")
db_port = os.environ.get("DB_PORT", "5432")
db_name = os.environ.get("DB_NAME", os.environ.get("POSTGRES_DB", "airflow"))
db_user = os.environ.get("DB_USER", os.environ.get("POSTGRES_USER", "airflow"))
db_password = os.environ.get("DB_PASSWORD", os.environ.get("POSTGRES_PASSWORD", ""))

if not db_password:
    raise ValueError("Missing DB_PASSWORD or POSTGRES_PASSWORD")

sql_file = sys.argv[1]
engine = create_engine(
    f"postgresql+psycopg2://{db_user}:{db_password}@{db_host}:{db_port}/{db_name}"
)

with engine.begin() as conn:
    conn.execute(text(open(sql_file, encoding="utf-8").read()))

print(f"DONE: {sql_file}")