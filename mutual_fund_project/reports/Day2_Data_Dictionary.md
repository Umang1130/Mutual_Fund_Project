# Mutual Fund Analytics
## Data Dictionary

This document describes the tables, columns, data types, business definitions, and source datasets used in the Mutual Fund Analytics SQLite database.

---

# 1. dim_fund

**Description**

Stores master information for each mutual fund scheme.

**Source**

01_fund_master.csv

| Column | Data Type | Business Definition |
|---------|-----------|--------------------|
| amfi_code | TEXT | Unique AMFI code identifying the mutual fund scheme |
| scheme_name | TEXT | Name of the mutual fund scheme |
| fund_house | TEXT | Asset Management Company (AMC) |
| category | TEXT | Scheme category (Large Cap, Mid Cap, ELSS, etc.) |
| expense_ratio | REAL | Annual expense ratio charged by the fund |

---

# 2. dim_date

**Description**

Calendar dimension used for time-based analysis.

**Source**

Generated from NAV history dates.

| Column | Data Type | Business Definition |
|---------|-----------|--------------------|
| date_id | INTEGER | Unique identifier for each date |
| date | DATE | Calendar date |
| year | INTEGER | Calendar year |
| month | INTEGER | Month number |
| quarter | INTEGER | Quarter number |
| is_weekday | INTEGER | 1 = Weekday, 0 = Weekend |

---

# 3. fact_nav

**Description**

Stores daily NAV values for every mutual fund.

**Source**

02_nav_history.csv

| Column | Data Type | Business Definition |
|---------|-----------|--------------------|
| amfi_code | TEXT | Foreign key referencing dim_fund |
| date | DATE | NAV date |
| nav | REAL | Net Asset Value |
| daily_return_pct | REAL | Daily percentage return |

---

# 4. fact_transactions

**Description**

Investor transaction records.

**Source**

08_investor_transactions.csv

| Column | Data Type | Business Definition |
|---------|-----------|--------------------|
| tx_id | INTEGER | Unique transaction ID |
| investor_id | INTEGER | Unique investor identifier |
| amfi_code | TEXT | Mutual fund identifier |
| date | DATE | Transaction date |
| amount | REAL | Transaction amount |
| transaction_type | TEXT | SIP, Lumpsum or Redemption |

---

# 5. fact_performance

**Description**

Performance metrics for each mutual fund.

**Source**

07_scheme_performance.csv

| Column | Data Type | Business Definition |
|---------|-----------|--------------------|
| amfi_code | TEXT | Fund identifier |
| as_of_date | DATE | Performance calculation date |
| return_1yr | REAL | One-year annual return |
| sharpe | REAL | Sharpe Ratio |
| alpha | REAL | Alpha value |
| max_dd | REAL | Maximum Drawdown |

---

# 6. fact_portfolio

**Description**

Portfolio holdings of each mutual fund.

**Source**

09_portfolio_holdings.csv

| Column | Data Type | Business Definition |
|---------|-----------|--------------------|
| amfi_code | TEXT | Fund identifier |
| stock_symbol | TEXT | Stock ticker |
| weight_pct | REAL | Portfolio allocation (%) |
| sector | TEXT | Industry sector |
| date | DATE | Portfolio reporting date |

---

# 7. fact_aum

**Description**

Assets Under Management (AUM) for each fund house.

**Source**

03_aum_by_fund_house.csv

| Column | Data Type | Business Definition |
|---------|-----------|--------------------|
| fund_house | TEXT | Asset Management Company |
| date | DATE | Reporting period |
| aum_crore | REAL | Total Assets Under Management (₹ Crore) |
| num_schemes | INTEGER | Number of schemes managed |

---

# 8. fact_sip_industry

**Description**

Industry-level SIP statistics.

**Source**

04_monthly_sip_inflows.csv

| Column | Data Type | Business Definition |
|---------|-----------|--------------------|
| month | DATE | Reporting month |
| sip_inflow_crore | REAL | Monthly SIP inflow (₹ Crore) |
| sip_accounts_crore | REAL | Total SIP accounts (Crore) |

---

## Database Summary

| Table | Type | Source |
|-------|------|--------|
| dim_fund | Dimension | 01_fund_master.csv |
| dim_date | Dimension | Generated |
| fact_nav | Fact | 02_nav_history.csv |
| fact_transactions | Fact | 08_investor_transactions.csv |
| fact_performance | Fact | 07_scheme_performance.csv |
| fact_portfolio | Fact | 09_portfolio_holdings.csv |
| fact_aum | Fact | 03_aum_by_fund_house.csv |
| fact_sip_industry | Fact | 04_monthly_sip_inflows.csv |

---

**Database:** SQLite

**Project:** Mutual Fund Analytics 

**Author:** Your Name

**Version:** 1.0