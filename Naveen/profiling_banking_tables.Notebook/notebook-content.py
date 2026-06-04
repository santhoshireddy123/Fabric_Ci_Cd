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

customer_df = spark.table("bronze_customers")
account_df =spark.table("bronze_accounts")
branches_df =spark.table("bronze_branches")
loans_df =spark.table("bronze_loans")
transactions_df =spark.table("bronze_transactions")
transactions_late_arriving_df =spark.table("bronze_transactions_late_arriving")

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# profiling the tables
from pyspark.sql import functions as F

def profile_customers(df):
    total = df.count()

    duplicates = df.groupBy("customer_id").count().filter(F.col("count") > 1).count()

    missing = df.filter(
        F.col("customer_name").isNull() |
        (F.trim(F.col("customer_name")) == "")
    ).count()

    invalid = df.filter(
        (F.col("age") < 0) | (F.col("age") > 120)
    ).count()

    remarks = "Duplicate IDs, Missing names, Invalid age"

    return total, duplicates, missing, invalid, remarks


def profile_accounts(df):
    total = df.count()

    duplicates = df.groupBy("account_id").count().filter(F.col("count") > 1).count()

    missing = df.filter(F.col("current_balance").isNull()).count()

    invalid = df.filter(F.col("current_balance") < 0).count()

    remarks = "Null/Negative balance"

    return total, duplicates, missing, invalid, remarks


def profile_transactions(df):
    total = df.count()

    duplicates = df.groupBy("transaction_id").count().filter(F.col("count") > 1).count()

    missing = df.filter(F.col("transaction_amount").isNull()).count()

    invalid = df.filter(
        (F.col("transaction_amount") < 0) |
        (~F.col("transaction_status").isin("Success", "Failed", "Pending"))
    ).count()

    remarks = "Duplicate txn, amount issues, invalid status"

    return total, duplicates, missing, invalid, remarks


def profile_loans(df):
    total = df.count()

    duplicates = df.groupBy("loan_id").count().filter(F.col("count") > 1).count()

    missing = df.filter(F.col("loan_amount").isNull()).count()

    invalid = df.filter(
        ~F.col("loan_status").isin("Active", "Closed", "Defaulted")
    ).count()

    remarks = "Invalid loan status"

    return total, duplicates, missing, invalid, remarks


def profile_branches(df):
    total = df.count()

    duplicates = df.groupBy("branch_id").count().filter(F.col("count") > 1).count()

    missing = df.filter(F.col("branch_name").isNull()).count()

    invalid = df.filter(
        ~F.col("region").isin("North", "South", "East", "West", "Central")
    ).count()

    remarks = "Invalid region / missing branch name"

    return total, duplicates, missing, invalid, remarks

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

def create_summary_df(spark, customer_df, account_df, transactions_df, loans_df, branches_df):

    data = []

    data.append(("Customers",) + profile_customers(customer_df))
    data.append(("Accounts",) + profile_accounts(account_df))
    data.append(("Transactions",) + profile_transactions(transactions_df))
    data.append(("Loans",) + profile_loans(loans_df))
    data.append(("Branches",) + profile_branches(branches_df))

    cols = [
        "Dataset",
        "Total_Records",
        "Duplicate_Records",
        "Missing_Values",
        "Invalid_Records",
        "Remarks"
    ]

    return spark.createDataFrame(data, cols)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

summary_df = create_summary_df(
    spark,
    customer_df,
    account_df,
    transactions_df,
    loans_df,
    branches_df
)

summary_df.show(truncate=False)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

summary_df.write.format("delta").mode("overwrite").saveAsTable("banking_data_quality_summary")

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }
