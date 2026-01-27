FROM apache/airflow:3.1.6
USER airflow
RUN pip install apache-airflow-providers-airbyte[http] \
  && pip install apache-airflow-providers-airbyte \
  && pip install dbt-snowflake