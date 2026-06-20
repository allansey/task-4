import sqlite3
import pandas as pd

# Connect to in-memory database
conn = sqlite3.connect(':memory:')

# Load CSV into Pandas DataFrame
df = pd.read_csv('Customers.csv')

# Write the data to a sqlite table
df.to_sql('Customers', conn, if_exists='replace', index=False)

# Read the SQL script
with open('queries.sql', 'r') as f:
    sql_script = f.read()

# Execute script (we need to handle it statement by statement to fetch results)
statements = sql_script.split(';')

with open('query_output.txt', 'w') as out:
    for statement in statements:
        statement = statement.strip()
        if not statement:
            continue
        out.write(f"Executing: {statement}\n")
        try:
            # We use pandas to run the query to easily format the output
            if statement.upper().startswith('SELECT'):
                res = pd.read_sql_query(statement, conn)
                out.write(res.to_string() + "\n")
            else:
                conn.execute(statement)
                out.write("Success.\n")
        except Exception as e:
            out.write(f"Error: {e}\n")
        out.write("-" * 50 + "\n\n")

print("Finished executing queries. Output saved to query_output.txt.")
