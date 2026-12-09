
-- VALIDATION: How many transactions occurred before the user signed up?
SELECT
    COUNT(*) AS invalid_transaction_count,
    ROUND(
        100.0 * COUNT(*) / (SELECT COUNT(*) FROM transactions), 2
    ) AS invalid_percentage
FROM transactions t
JOIN users u ON t.user_id = u.user_id
WHERE DATE(t.txn_date) < DATE(u.signup_date);


-- QUESTION A: How many users signed up in each county?
SELECT
    county,
    COUNT(DISTINCT user_id) AS total_users
FROM users
GROUP BY county
ORDER BY total_users DESC;


-- QUESTION B: Which acquisition channels bring in the most users?
SELECT
    acquisition_channel,
    COUNT(DISTINCT user_id) AS total_signups
FROM users
GROUP BY acquisition_channel
ORDER BY total_signups DESC;


-- QUESTION C: What is the transaction volume and value by product?
SELECT
    product,
    COUNT(txn_id) AS transaction_count,
    ROUND(SUM(amount), 2) AS total_transaction_value,
    ROUND(AVG(amount), 2) AS average_transaction_value
FROM transactions t
JOIN users u ON t.user_id = u.user_id
WHERE DATE(t.txn_date) >= DATE(u.signup_date)
GROUP BY product
ORDER BY total_transaction_value DESC;


-- QUESTION D: What is the monthly transaction volume and value?
SELECT
    STRFTIME('%Y-%m', t.txn_date) AS transaction_month,
    COUNT(t.txn_id) AS transaction_count,
    ROUND(SUM(t.amount), 2) AS transaction_value
FROM transactions t
JOIN users u ON t.user_id = u.user_id
WHERE DATE(t.txn_date) >= DATE(u.signup_date)
GROUP BY transaction_month
ORDER BY transaction_month;


-- QUESTION E: Which users generate the highest transaction value?
SELECT
    u.user_id,
    u.county,
    u.acquisition_channel,
    COUNT(t.txn_id) AS transaction_count,
    ROUND(SUM(t.amount), 2) AS total_spend
FROM users u
JOIN transactions t ON u.user_id = t.user_id
WHERE DATE(t.txn_date) >= DATE(u.signup_date)
GROUP BY u.user_id, u.county, u.acquisition_channel
ORDER BY total_spend DESC
LIMIT 10;


-- QUESTION F: What is the average transaction value by acquisition channel?
SELECT
    u.acquisition_channel,
    COUNT(t.txn_id) AS transaction_count,
    ROUND(AVG(t.amount), 2) AS average_transaction_value,
    ROUND(SUM(t.amount), 2) AS total_transaction_value
FROM users u
JOIN transactions t ON u.user_id = t.user_id
WHERE DATE(t.txn_date) >= DATE(u.signup_date)
GROUP BY u.acquisition_channel
ORDER BY average_transaction_value DESC;


-- QUESTION G: How does monthly transaction value change from the previous month?
WITH monthly_performance AS (
    SELECT
        STRFTIME('%Y-%m', t.txn_date) AS month,
        SUM(t.amount) AS monthly_value
    FROM transactions t
    JOIN users u ON t.user_id = u.user_id
    WHERE DATE(t.txn_date) >= DATE(u.signup_date)
    GROUP BY STRFTIME('%Y-%m', t.txn_date)
),
comparison AS (
    SELECT
        month,
        monthly_value,
        LAG(monthly_value) OVER (ORDER BY month) AS previous_month_value
    FROM monthly_performance
)
SELECT
    month,
    ROUND(monthly_value, 2) AS monthly_value,
    ROUND(previous_month_value, 2) AS previous_month_value,
    CASE
        WHEN previous_month_value IS NULL THEN 'No previous month'
        WHEN monthly_value > previous_month_value THEN 'Growth'
        WHEN monthly_value < previous_month_value THEN 'Decline'
        ELSE 'No change'
    END AS growth_status
FROM comparison
ORDER BY month;


-- QUESTION H: How does monthly signup growth compare with the previous month?
WITH monthly_signups AS (
    SELECT
        STRFTIME('%Y-%m', signup_date) AS month,
        COUNT(DISTINCT user_id) AS signup_count
    FROM users
    GROUP BY STRFTIME('%Y-%m', signup_date)
),
comparison AS (
    SELECT
        month,
        signup_count,
        LAG(signup_count) OVER (ORDER BY month) AS previous_month_signups
    FROM monthly_signups
)
SELECT
    month,
    signup_count,
    previous_month_signups,
    CASE
        WHEN previous_month_signups IS NULL THEN 'No previous month'
        WHEN signup_count > previous_month_signups THEN 'Growth'
        WHEN signup_count < previous_month_signups THEN 'Decline'
        ELSE 'No change'
    END AS signup_growth_status
FROM comparison
ORDER BY month;
