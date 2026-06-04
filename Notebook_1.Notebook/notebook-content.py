# Fabric notebook source

# METADATA ********************

# META {
# META   "kernel_info": {
# META     "name": "synapse_pyspark"
# META   },
# META   "dependencies": {
# META     "lakehouse": {
# META       "default_lakehouse": "435892cb-d093-4a50-8bf9-06d5dc8b0eb0",
# META       "default_lakehouse_name": "Day1lakehouse_Pavan",
# META       "default_lakehouse_workspace_id": "1520f691-7a0d-459c-a3d1-3d7052f703a7",
# META       "known_lakehouses": [
# META         {
# META           "id": "435892cb-d093-4a50-8bf9-06d5dc8b0eb0"
# META         }
# META       ]
# META     }
# META   }
# META }

# CELL ********************

# Welcome to your new notebook
# Type here in the cell editor to add code!


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

df = spark.read.format("csv").option("header","true").load("Files/Sample Data.csv")
# df now is a Spark DataFrame containing CSV data from "Files/Sample Data.csv".
display(df)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

df = spark.read.format("csv").option("header","true").load("Files/Sample Data.csv")
# df now is a Spark DataFrame containing CSV data from "Files/Sample Data.csv".
display(df)


abfss://1520f691-7a0d-459c-a3d1-3d7052f703a7@onelake.dfs.fabric.microsoft.com/435892cb-d093-4a50-8bf9-06d5dc8b0eb0/Files/Sample Data.csv

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

df = spark.read.format("csv").option("header","true").load("abfss://1520f691-7a0d-459c-a3d1-3d7052f703a7@onelake.dfs.fabric.microsoft.com/435892cb-d093-4a50-8bf9-06d5dc8b0eb0/Files/Sample Data.csv")
# df now is a Spark DataFrame containing CSV data from "Files/Sample Data.csv".
display(df)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }
