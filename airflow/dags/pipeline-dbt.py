import json
from airflow import DAG
from airflow.providers.airbyte.operators.airbyte import AirbyteTriggerSyncOperator
from airflow.providers.standard.operators.bash import BashOperator
from datetime import datetime, timedelta

dbt_path = "/opt/dbt"
manifest_path = f"{dbt_path}/target/manifest.json"

with open(manifest_path) as f:
    manifest = json.load(f)
    nodes = manifest['nodes']

CONN_ID = "a4ad4845-7a84-426d-bf0c-cf37027d3fca"

with DAG(
    dag_id="dbt_airbyte_dag",
    start_date= datetime(2026, 1, 27),
    catchup=False
) as dag:
    
    airbyte_sync = AirbyteTriggerSyncOperator(
        task_id = 'airbyte_sf',
        airbyte_conn_id='airbyte_conn',
        connection_id=CONN_ID,
        asynchronous=False,
        wait_seconds=3,
        timeout=3600
    )

    # 2. Run dbt to transform the data
    transform_data = BashOperator(
        task_id='dbt_run',
        bash_command=f'cd {dbt_path} && dbt run --profiles-dir /opt/dbt/.dbt'
    )


    # Set the order: Sync -> Transform -> Test
    airbyte_sync >> transform_data