# Fabric notebook source

# METADATA ********************

# META {
# META   "kernel_info": {
# META     "name": "synapse_pyspark"
# META   },
# META   "dependencies": {
# META     "lakehouse": {
# META       "default_lakehouse": "8210dceb-3775-4d61-a0ee-e0355a63d58e",
# META       "default_lakehouse_name": "lh_learning",
# META       "default_lakehouse_workspace_id": "1520f691-7a0d-459c-a3d1-3d7052f703a7",
# META       "known_lakehouses": [
# META         {
# META           "id": "8210dceb-3775-4d61-a0ee-e0355a63d58e"
# META         }
# META       ]
# META     },
# META     "warehouse": {
# META       "default_warehouse": "2567c2cc-1e96-46bf-9c43-860d54efcc66",
# META       "known_warehouses": [
# META         {
# META           "id": "2567c2cc-1e96-46bf-9c43-860d54efcc66",
# META           "type": "Lakewarehouse"
# META         }
# META       ]
# META     }
# META   }
# META }

# CELL ********************

from pyspark.sql.functions import *

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

customer_df = spark.table("lh_learning.dbo.bronze_customers")
account_df =spark.table("lh_learning.dbo.bronze_accounts")
branches_df =spark.table("lh_learning.dbo.bronze_branches")
loans_df =spark.table("lh_learning.dbo.bronze_loans")
transactions_df =spark.table("lh_learning.dbo.bronze_transactions")
transactions_late_arriving_df =spark.table("lh_learning.dbo.bronze_transactions_late_arriving")

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

display(customer_df)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

display(customer_df.select("customer_segment").distinct())

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

customer_df = customer_df.drop_duplicates(subset = ["customer_id"]).where(~col("customer_name").isNull())\
                                    .withColumn("gender", when(col("gender")=="M", "Male").otherwise(col("gender")))\
                                    .withColumn("customer_segment", when(col("customer_segment")=="prem", "Premium").otherwise(col("customer_segment")))\
                                    .where((col("age") >= "18") & (col("age")<="100"))

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

display(customer_df)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }
