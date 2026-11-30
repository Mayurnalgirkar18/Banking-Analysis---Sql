# 🏦 Banking SQL Analytics Project

An end-to-end SQL analytics project built on a relational **banking database** containing customers, accounts, cards, loans, branches and merchants. The project includes a complete schema design and **200 business-driven SQL questions** that progress from basic aggregations to advanced analytics using CTEs, window functions and set operations.

---

## 📑 Table of Contents

- [Project Overview](#-project-overview)
- [Key Performance Indicators](#-key-performance-indicators-kpis)
- [Key Insights](#-key-insights)
- [Database Schema](#-database-schema)
- [Entity Relationships](#-entity-relationships)
- [SQL Topics Covered](#-sql-topics-covered)
- [Repository Structure](#-repository-structure)
- [Getting Started](#-getting-started)
- [Sample Queries](#-sample-queries)
- [Skills Demonstrated](#-skills-demonstrated)
- [Author](#-author)

---

## 📌 Project Overview

Banks generate large volumes of customer, account, card and loan data. This project simulates that environment and uses SQL to answer real business questions such as:

- How large is the customer base, and how much money does the bank hold?
- How much has the bank lent out, and how healthy is its loan-to-deposit position?
- Which customers are high-value, high-risk, or have both deposits and loans?
- How do balances, credit scores and loans vary by account type, city and year?

**Objectives**

- Design a normalized banking schema with primary and foreign keys
- Calculate core banking KPIs using SQL
- Practice and demonstrate SQL from beginner to advanced level
- Produce customer segmentation and financial profiling queries

---

## 📊 Key Performance Indicators (KPIs)

| KPI | Value |
|---|---:|
| 👥 Total Customers | **50,000** |
| 💳 Total Bank Accounts | **75,000** |
| 📄 Total Loans | **30,000** |
| 🪪 Total Cards | **100,000** |
| 💰 Total Balance of All Customers | **$7,513,629,141** |
| 🏛️ Total Loan Amount Issued | **$4,502,670,498** |
| 📈 Average Account Balance | **$100,181.72** |
| 📉 Average Loan Amount | **$150,089.01** |

---

## 💡 Key Insights

Derived from the KPIs above:

- **Loan-to-Deposit Ratio (LDR) ≈ 59.9%** — total loans issued ($4.50B) relative to total deposits ($7.51B), indicating the bank lends out roughly 60 cents of every deposited dollar.
- **1.5 accounts per customer** on average (75,000 accounts / 50,000 customers).
- **2 cards per customer** and about **1.33 cards per account** on average.
- **60% loan penetration** — 30,000 loans against 50,000 customers (loans per customer; actual share of borrowers is calculated in Question 20 of Topic 1).
- The average loan (~$150K) is about **1.5×** the average account balance (~$100K).

---

## 🗄️ Database Schema

The database consists of **6 tables**:

| Table | Description | Key Columns |
|---|---|---|
| `customers` | Customer profile information | `customer_id` (PK), `first_name`, `last_name`, `email`, `city`, `credit_score`, `created_at` |
| `accounts` | Bank accounts held by customers | `account_id` (PK), `customer_id` (FK), `account_type`, `balance_usd`, `open_date` |
| `cards` | Debit / credit cards linked to accounts | `card_id` (PK), `account_id` (FK), `card_type`, `expiration_date` |
| `loans` | Loans issued to customers | `loan_id` (PK), `customer_id` (FK), `loan_amount`, `interest_rate`, `start_date` |
| `branches` | Bank branch details | `branch_id` (PK), `branch_name`, `manager_name` |
| `merchants` | Merchant directory | `merchant_id` (PK), `merchant_name`, `city` |

---

## 🔗 Entity Relationships

```mermaid
erDiagram
    CUSTOMERS ||--o{ ACCOUNTS : "owns"
    CUSTOMERS ||--o{ LOANS : "takes"
    ACCOUNTS  ||--o{ CARDS : "has"

    CUSTOMERS {
        varchar customer_id PK
        varchar first_name
        varchar last_name
        varchar email
        varchar city
        int credit_score
        date created_at
    }
    ACCOUNTS {
        varchar account_id PK
        varchar customer_id FK
        varchar account_type
        numeric balance_usd
        date open_date
    }
    CARDS {
        varchar card_id PK
        varchar account_id FK
        varchar card_type
        date expiration_date
    }
    LOANS {
        varchar loan_id PK
        varchar customer_id FK
        numeric loan_amount
        numeric interest_rate
        date start_date
    }
    BRANCHES {
        varchar branch_id PK
        varchar branch_name
        varchar manager_name
    }
    MERCHANTS {
        varchar merchant_id PK
        varchar merchant_name
        varchar city
    }
```

**Foreign keys**

- `accounts.customer_id` → `customers.customer_id`
- `cards.account_id` → `accounts.account_id`
- `loans.customer_id` → `customers.customer_id`

---

## 🧠 SQL Topics Covered

The project contains **10 topics with 20 questions each (200 total)**.

| # | Topic | Focus Areas |
|---|---|---|
| 1 | **Basic Business Analysis** | KPIs, totals, averages, min/max, LDR, customer segmentation |
| 2 | **Filtering, Sorting & Conditional Logic** | `WHERE`, `BETWEEN`, `LIKE`, `ORDER BY`, `LIMIT`, date filters, percentiles |
| 3 | **Aggregate Functions & GROUP BY** | `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`, `GROUP BY`, `HAVING` |
| 4 | **SQL Joins** | `INNER`, `LEFT`, `RIGHT`, `FULL OUTER`, anti-joins, multi-table joins |
| 5 | **CASE Statements** | Customer / account / loan categorization, conditional aggregation |
| 6 | **Subqueries** | Scalar, correlated and multi-row subqueries |
| 7 | **CTEs** | Single and multiple CTEs, customer financial summaries, growth analysis |
| 8 | **Window Functions** | `RANK`, `DENSE_RANK`, `ROW_NUMBER`, `LAG`, `LEAD`, running totals |
| 9 | **EXISTS, NOT EXISTS, ANY & ALL** | Existence checks, correlated queries, comparison operators |
| 10 | **Set Operations** | `UNION`, `UNION ALL`, `INTERSECT`, `EXCEPT` |

---

## 📁 Repository Structure

```
banking-sql-analytics/
│
├── banking_table_structure.sql   # Table creation scripts + foreign keys
├── Questions.sql                 # 200 SQL practice questions (10 topics)
└── README.md                     # Project documentation
```

---

## 🚀 Getting Started

### Prerequisites

- PostgreSQL 13+ (recommended) and a client such as **pgAdmin**, **DBeaver** or `psql`

### Setup

1. **Clone the repository**
   ```bash
   git clone https://github.com/<your-username>/banking-sql-analytics.git
   cd banking-sql-analytics
   ```

2. **Create a database**
   ```sql
   CREATE DATABASE banking_db;
   ```

3. **Create the tables and relationships**
   ```bash
   psql -U <your-user> -d banking_db -f banking_table_structure.sql
   ```

4. **Load your data** into the six tables (e.g., via `COPY` or your client's import tool).

5. **Run the analysis** by working through the questions in `Questions.sql`.

---

## 🔍 Sample Queries

**Total balance and average account balance**
```sql
SELECT
    SUM(balance_usd)           AS total_balance,
    ROUND(AVG(balance_usd), 2) AS avg_account_balance
FROM accounts;
```

**Loan-to-Deposit Ratio (LDR)**
```sql
SELECT
    ROUND(
        (SELECT SUM(loan_amount) FROM loans) * 100.0 /
        (SELECT SUM(balance_usd) FROM accounts), 2
    ) AS loan_to_deposit_ratio_pct;
```

**Top 3 customers by total balance in each city (CTE + window function)**
```sql
WITH customer_balance AS (
    SELECT c.customer_id,
           c.first_name,
           c.last_name,
           c.city,
           SUM(a.balance_usd) AS total_balance
    FROM customers c
    JOIN accounts a ON a.customer_id = c.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name, c.city
),
ranked AS (
    SELECT *,
           DENSE_RANK() OVER (PARTITION BY city ORDER BY total_balance DESC) AS rnk
    FROM customer_balance
)
SELECT * FROM ranked WHERE rnk <= 3;
```

---

## 🛠️ Skills Demonstrated

- Relational database design (PK / FK constraints)
- Business KPI development and reporting
- Data aggregation and customer segmentation
- Multi-table joins and anti-join patterns
- Advanced SQL: CTEs, subqueries, window functions, set operations
- Financial analysis: LDR, customer financial position, loan risk profiling

---

## 👤 Author

**Your Name**
- GitHub: [@your-username](https://github.com/your-username)
- LinkedIn: [your-linkedin](https://www.linkedin.com/in/your-linkedin)

⭐ If you found this project useful, consider giving it a star!
