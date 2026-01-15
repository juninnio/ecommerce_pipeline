set airbyte_role = 'AIRBYTE_ROLE';
set airbyte_username = 'AIRBYTE_USER';
set airbyte_warehouse = 'AIRBYTE_WAREHOUSE';
set airbyte_database = 'ECOM_SALES';
set airbyte_schema = 'AIRBYTE_SCHEMA';
SET airbyte_fq_schema = $airbyte_database || '.' || $airbyte_schema;


set airbyte_password = 'admin123';

begin;

use role securityadmin;
create role if not exists identifier($airbyte_role);
grant role identifier($airbyte_role) to role SYSADMIN;

create user if not exists identifier($airbyte_username)
password = $airbyte_password
default_role = $airbyte_role
default_warehouse = $airbyte_warehouse;

grant role identifier($airbyte_role) to user identifier($airbyte_username);

use role sysadmin;

create warehouse if not exists identifier($airbyte_warehouse)
warehouse_size = xsmall
warehouse_type = standard
auto_suspend = 60
auto_resume = true
initially_suspended = true;

create database if not exists identifier($airbyte_database);

grant USAGE
on warehouse identifier($airbyte_warehouse)
to role identifier($airbyte_role);

grant USAGE, CREATE SCHEMA
on database identifier($airbyte_database)
to role identifier($airbyte_role);

commit;

begin;

USE DATABASE identifier($airbyte_database);
CREATE SCHEMA IF NOT EXISTS identifier($airbyte_schema);

GRANT USAGE
ON SCHEMA IDENTIFIER($airbyte_fq_schema)
TO ROLE IDENTIFIER($airbyte_role);

GRANT CREATE TABLE,
      CREATE STAGE,
      CREATE FILE FORMAT
ON SCHEMA IDENTIFIER($airbyte_fq_schema)
TO ROLE IDENTIFIER($airbyte_role);

commit;