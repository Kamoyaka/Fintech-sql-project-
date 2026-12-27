# Fintech Customer Access and Transaction Audit System

SQL-based fintech database project built in **SQLPhone** to manage customer records, accounts, access logs, transaction states (`successful`, `failed`, `pending`, `reversed`), and audit reporting.

## Tools Used
- **SQLPhone** – Android app used to create tables, insert sample records, and run SQL queries.
- **SQL (SQLite)** – Database creation, data validation, reporting, and audit queries.

## Repository Structure
- `sql/01_schema.sql` – Table definitions and constraints
- `sql/02_seed_data.sql` – Sample records for testing
- `sql/03_audit_queries.sql` – Reporting and investigation queries
- Root image files – SQLPhone schema, table value, and query output screenshots

## Schema & Table Screenshots
- ![Create users table](create%20table%20users.png)
- ![Create customers table](create%20table%20for%20customers.png)
- ![Create account table](create%20table%20for%20account.png)
- ![Create access_logs table](create%20table%20for%20access_logs.png)

## Sample Data Screenshots
- ![Customer values](customer%20values.png)
- ![Account values](account%20values.png)
- ![Access logs values](access_logs%20values.jpeg)

## Query & Audit Outputs
- ![Total money held in all accounts](4.%20Total%20money%20held%20in%20all%20accounts.png)
- ![Counting transactions by status](6.Counting%20transactions%20by%20status..png)
- ![Finding the biggest transaction](7.Finding%20the%20biggest%20transaction.png)
- ![Average account balance](8.Average%20account%20balance..png)
- ![Customers with balance over 2000](10.Only%20customers%20with%20balance%20over%202000.png)
