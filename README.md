# 🏪 E-commerce Data Pipeline

**Modern ELT Pipeline**: Kaggle CSV → PostgreSQL → Airbyte → Snowflake → dbt → Analytics

## 🏗️ Architecture Overview

```mermaid
graph LR
    A[CSV Data] --> B[PostgreSQL]
    B --> C[Airbyte]
    C --> D[Snowflake]
    D --> E[dbt]
    E --> F[BI Tools]
```

## 🎯 **What This Project Demonstrates**

✅ **Data Ingestion**: Python script loads CSV to PostgreSQL  
✅ **Data Integration**: Airbyte syncs PostgreSQL → Snowflake  
✅ **Data Transformation**: dbt transforms raw data into analytics-ready models  
✅ **Data Orchestration**: Airflow schedules and orchestrates the pipeline  
✅ **Modern Stack**: Industry-standard tools and best practices  

## 🚀 **Quick Start**

### **1. PostgreSQL Setup**
```bash
# Start PostgreSQL (Docker)
docker run --name postgres-ecom \
  -e POSTGRES_USER=admin \
  -e POSTGRES_PASSWORD=admin \
  -e POSTGRES_DB=ecom_db \
  -p 5432:5432 -d postgres:13

# Load data
python postgres-setup/postgres_migration.py
```

### **2. Snowflake Setup**
```sql
-- Run script : setup.sql
```

### **3. Airbyte Configuration**
1. Install Airbyte
2. Create PostgreSQL source connection
3. Create Snowflake destination connection
4. Set up sync: `raw_ecommerce_sales` table

### **4. Airflow Orchestration**
The pipeline is orchestrated using Airflow. The DAG `dbt_airbyte_dag` performs the following steps:
1. **Airbyte Sync**: Triggers Airbyte to sync data from PostgreSQL to Snowflake.
2. **DBT Transformation**: Runs `dbt run` to transform the data in Snowflake.

To run the pipeline:
```bash
cd airflow/
docker-compose up -d
```

### **5. dbt Development**
```bash
cd dbt-project/
dbt deps
dbt run
dbt test
```

## 📊 **Data Models**

### **Staging Layer** (`PUBLIC_STAGING`)
- **`stg_sales`**: Cleaned, typed raw sales data (VIEW)

### **Marts Layer** (`PUBLIC_MARTS`)  
- **`fct_sales`**: Sales fact table with metrics (TABLE)
- **`dim_cust`**: Customer dimension with latest attributes (TABLE)  
- **`dim_products`**: Product dimension with categories (TABLE)

### **Performance Optimization**
- Views for staging (lightweight, always fresh)
- Tables for marts (fast queries, pre-computed)
- Proper schema organization

## 🛠️ **Technologies Used**

| Component | Technology | Purpose |
|-----------|------------|---------|
| **Source** | PostgreSQL | Operational database |
| **Integration** | Airbyte | ELT pipeline |  
| **Warehouse** | Snowflake | Cloud data warehouse |
| **Transform** | dbt | Data modeling & testing |
| **Orchestration** | Airflow | Pipeline scheduling |