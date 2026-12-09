# PesaPap Growth Analytics

## Project Summary

This project analyses the growth performance of PesaPap, a Kenyan digital-payments start-up.

The analysis covers user acquisition, transaction performance, customer segmentation, cohort retention, data quality and an A/B experiment comparing two onboarding screens.

The project uses Python, Pandas, NumPy, SQLite and SciPy.

## Dataset Overview

The project uses three generated datasets:

- users.csv: 3,000 registered users.
- transactions.csv: 12,000 transactions.
- experiment.csv: 3,000 experiment participants.

The generator uses random seed 77.

## Database Tables and Relationships

### 1. users

Stores user registration and acquisition information.

Columns:
- user_id: Primary Key
- signup_date
- county
- acquisition_channel

### 2. transactions

Stores transaction-level information.

Columns:
- txn_id: Primary Key
- user_id: Foreign Key referencing users.user_id
- txn_date
- product
- amount

### 3. experiment

Stores onboarding experiment assignments and conversion outcomes.

Columns:
- user_id: Primary Key and Foreign Key referencing users.user_id
- group
- converted

## Data Validation

Transactions dated before a user's signup date were identified as invalid for post-signup behavioural analysis.

Total affected transactions: 3737

Percentage affected: 31.14%

Original data is preserved. Invalid transactions are excluded from lifecycle, RFM and cohort behavioural calculations.

## Analysis Performed

1. SQL analysis answering business questions a-h.
2. KPI scorecard and metric dictionary.
3. RFM customer segmentation.
4. Monthly cohort retention analysis.
5. A/B experiment analysis.
6. Growth recommendation.

The SQL questions a-h are proposed business questions because their individual wording was not included in the supplied assignment brief.

## KPI Scorecard

The notebook calculates:
- Total signups
- Valid transactions
- Unique transacting users
- Total transaction value
- Average transaction value
- Transactions per active user
- Experiment conversion rate

A metric dictionary defines each KPI, its meaning and calculation.

## RFM Analysis

Customers are scored using:
- Recency
- Frequency
- Monetary value

Segments include Champions, Loyal Customers, Recent Customers, At Risk and Other Customers.

## Cohort Analysis

Users are grouped by signup month. Retention measures the proportion of the original signup cohort with valid transaction activity in each subsequent month.

Incomplete observation periods are explicitly flagged.

## Experiment Results

- Group A conversion rate: 10.46%
- Group B conversion rate: 13.81%
- Absolute lift: 3.34 percentage points
- Relative lift: 31.96%
- Chi-square p-value: 0.006134
- 95% confidence interval: 1.01 to 5.67 percentage points

## Headline Recommendation

Roll out the simplified onboarding screen cautiously and monitor performance.

## How to Run the Project

1. Install the libraries listed in requirements.txt.
2. Run generate_data.py to create the CSV datasets.
3. Open pesapap_analysis.ipynb in Google Colab or Jupyter Notebook.
4. Run all cells from top to bottom.
5. The notebook creates pesapap.db, executes the SQL queries and produces the analysis.

## Project Files

- README.md
- generate_data.py
- pesapap_analysis.ipynb
- sql/queries.sql
- reports/growth_memo.md
- requirements.txt
- .gitignore

## Tools Used

Python, Pandas, NumPy, SQLite, SQL and SciPy.
