#Tasks :1)Extraction from 3 sources,2)Load into  s3 bucket,3)Extraction from s3 bucket,4)Load into Databricks, 5)Transform with dbt
#Operators: Postgres,s3,googlesheets,databricks,dbt
from airflow.sdk import DAG
from airflow.providers.airbyte.operators.airbyte import AirbyteTriggerSyncOperator
from pendulum import datetime

with DAG(
    dag_id ="cdebite-data-pipeline",
    start_date=datetime(2026,12,30),
    schedule=None
):
    extract_postgres_to_s3 = AirbyteTriggerSyncOperator(
        task_id = "extract_postgres_to_s3",
        airbyte_conn_id =""
    )

