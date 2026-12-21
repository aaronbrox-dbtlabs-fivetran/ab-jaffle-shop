{# Live demo: build the staging step as a table; catalogs.yml supplies Iceberg. #}
{# materialized overrides the staging folder's view default. #}
{# catalog_name selects the Horizon catalog and inherits its Iceberg format. #}
{{ config(
    materialized='table',
    catalog_name='orders_iceberg_demo',
) }}

{# Snowflake shortcut: omit catalog_name and set table_format='iceberg' to use Horizon. #}

{# Iceberg storage and format — optional arguments for config() on Snowflake. #}
{# base_location_root='demo': replace the default _dbt prefix (custom volume only). #}
{# base_location_subpath='orders': append a table-specific path (custom volume only; model-only). #}
{# iceberg_version=3: choose v3 features such as deletion vectors (the default is v2). #}

{# Snowflake-specific settings — optional arguments for config(). #}
{# external_volume='DEMO_VOL': override the catalog with an existing Snowflake external volume. #}
{# change_tracking=True: enable change tracking on this table. #}
{# data_retention_time_in_days=1: set the table's Time Travel retention. #}
{# max_data_extension_time_in_days=14: cap retention extensions for streams. #}
{# storage_serialization_policy='COMPATIBLE': alternative is 'OPTIMIZED'; choose at creation. #}

{# AWS alternatives — see catalogs.yml for infrastructure and catalog examples. #}
{# S3 with Horizon: keep catalog_name='orders_iceberg_demo' and use external_volume='DEMO_S3_VOLUME'. #}
{# S3 with Glue: use catalog_name='orders_shared_glue' in the Athena writer model. #}
{# Snowflake then reads the existing Glue table as a source for the downstream model. #}

select
        id as order_id,           -- One unique order per row.

        user_id as customer_id,   -- Customer key used by downstream models.
        order_date,               -- Order date as supplied by the source.
        status as order_status    -- Order status as supplied by the source.

    from {{ source('jaffle_shop', 'orders') }}  -- Same raw input as the original view.
