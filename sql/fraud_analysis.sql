SELECT COUNT(*) AS total_transactions
FROM transactions;
-- 2. Normal vs Fraud Transactions

SELECT
    Class,
    COUNT(*) AS transaction_count
FROM transactions
GROUP BY Class;
-- 3. Total Fraud Transaction Amount

SELECT
    COUNT(*) AS fraud_transactions,
    ROUND(SUM(Amount), 2) AS total_fraud_amount,
    ROUND(AVG(Amount), 2) AS average_fraud_amount
FROM transactions
WHERE Class = 1;
-- 4. Highest Fraud Transaction

SELECT
    MAX(Amount) AS highest_fraud_amount
FROM transactions
WHERE Class = 1;
-- 5. Top 10 Highest Fraud Transactions

SELECT
    Time,
    Amount
FROM transactions
WHERE Class = 1
ORDER BY Amount DESC
LIMIT 10;
-- 6. Fraud Percentage

SELECT
    COUNT(*) AS total_transactions,
    SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END) AS fraud_transactions,
    ROUND(
        SUM(CASE WHEN Class = 1 THEN 1.0 ELSE 0 END)
        * 100.0 / COUNT(*), 4
    ) AS fraud_percentage
FROM transactions;
-- 7. Average Transaction Amount: Normal vs Fraud

SELECT
    CASE
        WHEN Class = 0 THEN 'Normal'
        ELSE 'Fraud'
    END AS transaction_type,
    COUNT(*) AS total_transactions,
    ROUND(AVG(Amount), 2) AS average_amount
FROM transactions
GROUP BY Class;
-- 8. Fraud Transactions by Time

SELECT
    Time,
    Amount
FROM transactions
WHERE Class = 1
ORDER BY Time ASC
LIMIT 10;
-- 9. Total Transaction Amount: Normal vs Fraud

SELECT
    CASE
        WHEN Class = 0 THEN 'Normal'
        ELSE 'Fraud'
    END AS transaction_type,
    ROUND(SUM(Amount), 2) AS total_amount
FROM transactions
GROUP BY Class;
-- 10. Fraud Transactions by Amount Range

SELECT
    CASE
        WHEN Amount < 50 THEN 'Below 50'
        WHEN Amount BETWEEN 50 AND 100 THEN '50 - 100'
        WHEN Amount BETWEEN 100 AND 500 THEN '100 - 500'
        ELSE 'Above 500'
    END AS amount_range,
    COUNT(*) AS fraud_count
FROM transactions
WHERE Class = 1
GROUP BY amount_range
ORDER BY fraud_count DESC;
-- 11. Fraud Percentage by Amount Range

SELECT
    CASE
        WHEN Amount < 50 THEN 'Below 50'
        WHEN Amount BETWEEN 50 AND 100 THEN '50 - 100'
        WHEN Amount BETWEEN 100 AND 500 THEN '100 - 500'
        ELSE 'Above 500'
    END AS amount_range,
    COUNT(*) AS fraud_count,
    ROUND(COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM transactions WHERE Class = 1), 2
    ) AS fraud_percentage
FROM transactions
WHERE Class = 1
GROUP BY amount_range
ORDER BY fraud_count DESC;
-- 12. Fraud Transactions by Time Period

SELECT
    CASE
        WHEN Time < 43200 THEN 'Period 1'
        WHEN Time < 86400 THEN 'Period 2'
        WHEN Time < 129600 THEN 'Period 3'
        ELSE 'Period 4'
    END AS time_period,
    COUNT(*) AS fraud_count,
    ROUND(AVG(Amount), 2) AS average_fraud_amount
FROM transactions
WHERE Class = 1
GROUP BY time_period
ORDER BY time_period;
-- 13. Normal vs Fraud by Time Period

SELECT
    CASE
        WHEN Time < 43200 THEN 'Period 1'
        WHEN Time < 86400 THEN 'Period 2'
        WHEN Time < 129600 THEN 'Period 3'
        ELSE 'Period 4'
    END AS time_period,

    COUNT(*) AS total_transactions,

    SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END)
        AS fraud_transactions,

    ROUND(
        SUM(CASE WHEN Class = 1 THEN 1.0 ELSE 0 END)
        * 100.0 / COUNT(*), 3
    ) AS fraud_percentage

FROM transactions
GROUP BY time_period
ORDER BY time_period;
-- 14. Final Fraud Analysis Summary

SELECT
    COUNT(*) AS total_transactions,

    SUM(CASE WHEN Class = 0 THEN 1 ELSE 0 END)
        AS normal_transactions,

    SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END)
        AS fraud_transactions,

    ROUND(
        SUM(CASE WHEN Class = 1 THEN 1.0 ELSE 0 END)
        * 100.0 / COUNT(*), 4
    ) AS fraud_percentage,

    ROUND(
        SUM(CASE WHEN Class = 1 THEN Amount ELSE 0 END), 2
    ) AS total_fraud_amount

FROM transactions;