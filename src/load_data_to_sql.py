
import pandas as pd
import sqlite3
from pathlib import Path

# Get the main project folder
BASE_DIR = Path(__file__).resolve().parent.parent

# Define file paths
DATA_PATH = BASE_DIR / "data" / "processed" / "cleaned_creditcard.csv"
DB_PATH = BASE_DIR / "sql" / "fraud_analysis.db"

# Load cleaned dataset
df = pd.read_csv(DATA_PATH)

# Connect to SQLite database
connection = sqlite3.connect(DB_PATH)

# Load data into SQL table
df.to_sql(
    "transactions",
    connection,
    if_exists="replace",
    index=False
)

print("Data successfully loaded into SQLite!")

# Verify records
result = pd.read_sql(
    "SELECT COUNT(*) AS total_records FROM transactions",
    connection
)

print(result)

connection.close()
