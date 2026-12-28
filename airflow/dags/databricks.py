from airflow.sdk import DAG, chain
from airflow.providers.databricks.operators.databricks import DatabricksCopyIntoOperator
from airflow.providers.databricks.operators.databricks_workflow import (
    DatabricksWorkflowTaskGroup,
)
from pendulum import datetime

connection_id = "databricks_default"

with DAG(
    dag_id ="Data_Ingestion_into_datawarehouse",
    start_date=datetime(2026,12,23),
    schedule=None
):
    load_s3_to_databricks = DatabricksCopyIntoOperator(
        task_id="load_s3_to_databricks",
        databricks_conn_id=connection_id,
        table_name="app_events",
        file_format="PARQUET",
        file_location="s3://cdebite-raw-data-nenyejessi/cdebite_s3/cdebite/2026_12_19_1797723321340_/cdebite/app_events/",
        force_copy=True,
    )