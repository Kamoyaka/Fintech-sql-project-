# Fintech Customer Access and Transaction Audit System

SQL-based fintech database project built in **SQLPhone** to manage customer records, accounts, access logs, transaction states (`successful`, `failed`, `pending`, `reversed`), and audit reporting.

## Tools Used
- **SQLPhone** – Android app used to create tables, insert sample records, and run SQL queries.
- **SQL (SQLite)** – Database creation, data validation, reporting, and audit queries.

## Repository Structure
- `sql/01_schema.sql` – Table definitions and constraints
- `sql/02_seed_data.sql` – Sample records for testing
- `sql/03_audit_queries.sql` – Reporting and investigation queries
- `screenshots/` – SQLPhone schema, table value, and query output screenshots
- `Fintech_Project_Overview_Fixed.pdf` – Cleaned and aligned project report, corrected SQL scripts, and audit summary

## Documentation
- **[Fintech_Project_Overview_Fixed.pdf](Fintech_Project_Overview_Fixed.pdf)** – Full project overview with fixed `transactions` schema, verified row counts (4 users, 8 customers, 8 accounts, 10 transactions, 8 access logs), and corrected conclusion.

## Schema & Table Screenshots
- ![Create users table](screenshots/create%20table%20users.png)
- ![Create customers table](screenshots/create%20table%20for%20customers.png)
- ![Create account table](screenshots/create%20table%20for%20account.png)
- ![Create access_logs table](screenshots/create%20table%20for%20access_logs.png)

## Sample Data Screenshots
- ![Customer values](screenshots/customer%20values.png)
- ![Account values](screenshots/account%20values.png)
- ![Access logs values](screenshots/access_logs%20values.jpeg)

## Query & Audit Outputs
- ![Total money held in all accounts](screenshots/4.%20Total%20money%20held%20in%20all%20accounts.png)
- ![Counting transactions by status](screenshots/6.Counting%20transactions%20by%20status..png)
- ![Finding the biggest transaction](screenshots/7.Finding%20the%20biggest%20transaction.png)
- ![Average account balance](screenshots/8.Average%20account%20balance..png)
- ![Customers with balance over 2000](screenshots/10.Only%20customers%20with%20balance%20over%202000.png)
