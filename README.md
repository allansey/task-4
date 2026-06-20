# Data Analyst Internship - Task 4

This repository contains the deliverables for Task 4: SQL for Data Analysis.

## Objective
The objective of this task is to use SQL queries to extract and analyze data from a database. This includes using various SQL clauses (SELECT, WHERE, ORDER BY, GROUP BY), writing subqueries, performing Joins, using aggregate functions, creating views, and applying indexes.

## Contents
- **`Customers.csv`**: The dataset used for the analysis containing customer information.
- **`queries.sql`**: The SQL file containing all the queries addressing the task hints. A mock `Orders` table was created and populated to demonstrate JOINs, Subqueries, and Aggregate Functions on order amounts.
- **`run_queries.py`**: A Python script to execute the SQL queries against an in-memory SQLite database populated from the CSV data.
- **`query_output.txt`**: The output from the executed SQL queries, which acts as the text-based equivalent of screenshots of the output.
- **`interview_answers.txt`**: A text file containing answers to the interview questions.

## How to Run the Queries
If you have Python installed, you can execute the queries and generate the output using the following command:
```bash
python run_queries.py
```
This will load `Customers.csv` into a SQLite database, execute `queries.sql`, and generate `query_output.txt`.

## Tasks Completed
- [x] Used SELECT, WHERE, ORDER BY, GROUP BY
- [x] Used JOINS (INNER, LEFT, RIGHT)
- [x] Written subqueries
- [x] Used aggregate functions (SUM, AVG)
- [x] Created views for analysis
- [x] Optimized queries with indexes
- [x] Answered interview questions
