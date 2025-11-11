-- Example Gold table: daily revenue by channel

CREATE OR REPLACE TABLE gold_daily_revenue AS
SELECT
  DATE(order_ts) AS order_date,
  channel,
  SUM(order_value) AS total_revenue,
  COUNT(DISTINCT customer_id) AS unique_customers
FROM silver_transactions
GROUP BY 1,2;
