-- Validation: How many transactions occur before the user's recorded signup_date?
SELECT
    COUNT(*) AS pre_signup_txns,
    COUNT(DISTINCT t.user_id) AS affected_users,
    ROUND(SUM(t.amount), 2) AS pre_signup_volume_kes
FROM transactions t
JOIN users u ON t.user_id = u.user_id
WHERE t.txn_date < u.signup_date;

-- Question (a): What is the total user base, active transacting users, total transaction count, and total GTV (KES)?
SELECT
    (SELECT COUNT(*) FROM users) AS total_registered_users,
    COUNT(DISTINCT user_id) AS active_users,
    COUNT(*) AS valid_txn_count,
    ROUND(SUM(amount), 2) AS total_gtv_kes,
    ROUND(AVG(amount), 2) AS avg_txn_value_kes
FROM valid_transactions;

-- Question (b): Which products drive the highest transaction volume and total value (KES)?
SELECT
    product,
    COUNT(*) AS txn_count,
    ROUND(SUM(amount), 2) AS total_value_kes,
    ROUND(AVG(amount), 2) AS avg_amount_kes,
    ROUND(100.0 * SUM(amount) / SUM(SUM(amount)) OVER (), 2) AS value_share_pct
FROM valid_transactions
GROUP BY product
ORDER BY total_value_kes DESC;

-- Question (c): Which counties generate the most active users and total transaction value?
SELECT
    u.county,
    COUNT(DISTINCT u.user_id) AS registered_users,
    COUNT(DISTINCT vt.user_id) AS active_users,
    COUNT(vt.txn_id) AS txn_count,
    ROUND(COALESCE(SUM(vt.amount), 0), 2) AS total_value_kes
FROM users u
LEFT JOIN valid_transactions vt ON u.user_id = vt.user_id
GROUP BY u.county
ORDER BY total_value_kes DESC;

-- Question (d): How does user acquisition and revenue perform across acquisition channels?
SELECT
    u.acquisition_channel,
    COUNT(DISTINCT u.user_id) AS users_acquired,
    COUNT(DISTINCT vt.user_id) AS activated_users,
    ROUND(100.0 * COUNT(DISTINCT vt.user_id) / COUNT(DISTINCT u.user_id), 2) AS activation_rate_pct,
    ROUND(COALESCE(SUM(vt.amount), 0), 2) AS total_value_kes,
    ROUND(COALESCE(SUM(vt.amount), 0) / COUNT(DISTINCT u.user_id), 2) AS arpu_kes
FROM users u
LEFT JOIN valid_transactions vt ON u.user_id = vt.user_id
GROUP BY u.acquisition_channel
ORDER BY total_value_kes DESC;

-- Question (e): What is the monthly trend in active users, transaction volume, and total value?
SELECT
    SUBSTR(txn_date, 1, 7) AS txn_month,
    COUNT(DISTINCT user_id) AS monthly_active_users,
    COUNT(*) AS txn_count,
    ROUND(SUM(amount), 2) AS monthly_gtv_kes
FROM valid_transactions
GROUP BY SUBSTR(txn_date, 1, 7)
ORDER BY txn_month;

-- Question (f): Who are the top 10 highest-spending users and what is their primary county and channel?
SELECT
    u.user_id,
    u.county,
    u.acquisition_channel,
    COUNT(vt.txn_id) AS txn_count,
    ROUND(SUM(vt.amount), 2) AS total_spend_kes
FROM users u
JOIN valid_transactions vt ON u.user_id = vt.user_id
GROUP BY u.user_id, u.county, u.acquisition_channel
ORDER BY total_spend_kes DESC
LIMIT 10;

-- Question (g): How are active users segmented by spend tier using a CTE and CASE WHEN?
WITH user_spend AS (
    SELECT
        u.user_id,
        COUNT(vt.txn_id) AS txn_count,
        COALESCE(SUM(vt.amount), 0) AS total_spend
    FROM users u
    LEFT JOIN valid_transactions vt ON u.user_id = vt.user_id
    GROUP BY u.user_id
)
SELECT
    CASE
        WHEN total_spend = 0 THEN 'Inactive (KES 0)'
        WHEN total_spend < 3000 THEN 'Low Spend (< KES 3,000)'
        WHEN total_spend < 10000 THEN 'Mid Spend (KES 3,000 - 9,999)'
        ELSE 'High Value (>= KES 10,000)'
    END AS spend_tier,
    COUNT(*) AS user_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS user_share_pct,
    ROUND(SUM(total_spend), 2) AS tier_revenue_kes
FROM user_spend
GROUP BY spend_tier
ORDER BY tier_revenue_kes DESC;

-- Question (h): What is the month-over-month percentage growth in transaction value using a CTE, CASE WHEN, and LAG?
WITH monthly_totals AS (
    SELECT
        SUBSTR(txn_date, 1, 7) AS txn_month,
        ROUND(SUM(amount), 2) AS current_gtv
    FROM valid_transactions
    GROUP BY SUBSTR(txn_date, 1, 7)
),
lagged_totals AS (
    SELECT
        txn_month,
        current_gtv,
        LAG(current_gtv) OVER (ORDER BY txn_month) AS prev_gtv
    FROM monthly_totals
)
SELECT
    txn_month,
    current_gtv,
    prev_gtv,
    CASE
        WHEN prev_gtv IS NULL THEN NULL
        ELSE ROUND(100.0 * (current_gtv - prev_gtv) / prev_gtv, 2)
    END AS mom_growth_pct
FROM lagged_totals
ORDER BY txn_month;
