-- Databricks SQL
-- Clean and standardize Bronze → Silver

CREATE OR REPLACE TABLE silver_transactions AS
SELECT
  CAST(order_id AS STRING) AS order_id,
  CAST(customer_id AS STRING) AS customer_id,
  CAST(order_value AS DOUBLE) AS order_value,
  CAST(order_ts AS TIMESTAMP) AS order_ts,
  LOWER(channel) AS channel,
  ingested_at
FROM delta.`/mnt/demo/bronze/transactions`
WHERE order_value >= 0;
