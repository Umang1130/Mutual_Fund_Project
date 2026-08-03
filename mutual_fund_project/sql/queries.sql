-- top 5 funds by AUM

SELECT
    fund_house,
    SUM(aum_crore) AS total_aum
FROM fact_aum
GROUP BY fund_house
ORDER BY total_aum DESC
LIMIT 5;

-- average NAV per month
SELECT
    strftime('%Y-%m', date) AS month,
    ROUND(AVG(nav),2) AS average_nav
FROM fact_nav
GROUP BY month
ORDER BY month;

-- 3. SIP Year-over-Year Growth
SELECT
    strftime('%Y', month) AS year,
    SUM(sip_inflow_crore) AS total_sip_inflow
FROM fact_sip_industry
GROUP BY year
ORDER BY year;

-- 4. Transactions by State
SELECT
    state,
    COUNT(*) AS total_transactions,
    ROUND(SUM(anuual_income_lakh),2) AS total_amount
FROM fact_transactions
GROUP BY state
ORDER BY total_transactions DESC;


-- 5. Funds with Expense Ratio < 1%
SELECT
    scheme_name,
    fund_house,
    category,
    expense_ratio
FROM dim_fund
WHERE expense_ratio < 1
ORDER BY expense_ratio ASC;

-- 6. Top 10 Performing Funds (1-Year Return)
SELECT
    d.scheme_name,
    p.return_1yr
FROM fact_performance p
JOIN dim_fund d
ON p.amfi_code = d.amfi_code
ORDER BY p.return_1yr DESC
LIMIT 10;

-- 7. Highest NAV Recorded for Each Fund
SELECT
    amfi_code,
    MAX(nav) AS highest_nav
FROM fact_nav
GROUP BY amfi_code
ORDER BY highest_nav DESC;

-- 8. Average Portfolio Weight by Sector
SELECT
    sector,
    ROUND(AVG(weight_pct),2) AS average_weight
FROM fact_portfolio
GROUP BY sector
ORDER BY average_weight DESC;

-- 9. Average Sharpe Ratio by Category
SELECT
    d.category,
    ROUND(AVG(p.sharpe),2) AS average_sharpe
FROM fact_performance p
JOIN dim_fund d
ON p.amfi_code = d.amfi_code
GROUP BY d.category
ORDER BY average_sharpe DESC;

-- 10. Transaction Type Distribution
SELECT
    transaction_type,
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount),2) AS total_amount
FROM fact_transactions
GROUP BY transaction_type
ORDER BY total_amount DESC;