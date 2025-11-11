# Databricks notebook source
# Bronze layer ingestion using Auto Loader style pattern (illustrative).

from pyspark.sql.functions import *
from pyspark.sql.types import *

raw_path = "/mnt/demo/raw/transactions"
bronze_path = "/mnt/demo/bronze/transactions"

schema = StructType([
    StructField("order_id", StringType()),
    StructField("customer_id", StringType()),
    StructField("order_value", DoubleType()),
    StructField("order_ts", TimestampType()),
    StructField("channel", StringType())
])

df = (spark.read
      .format("csv")
      .option("header", True)
      .schema(schema)
      .load("dbfs:/FileStore/databricks-lakehouse-foundation/datasets/transactions.csv"))

(df
 .withColumn("ingested_at", current_timestamp())
 .write
 .format("delta")
 .mode("overwrite")
 .save(bronze_path))
