-- Business Question: Which database is currently selected?
-- use fraud_detection_analysis;
-- SELECT DATABASE();
-- Business Question: Import the cleaned fraud transaction dataset into MySQL.
-- LOAD DATA LOCAL INFILE
-- 'E:/Fraud_Detection_Analytics/Data/Processed/fraud_transactions_clean.csv'
-- INTO TABLE fraud_transactions
-- FIELDS TERMINATED BY ','
-- ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS
-- (
--     transaction_date,
--     category,
--     amt,
--     is_fraud,
--     distance_km,
--     transaction_hour,
--     amount_group,
--     time_group,
--     transaction_month,
--     day_of_week,
--     dataset_split
-- );
-- Business Question: Check whether transaction_hour contains only zero values.
-- SELECT
--     MIN(transaction_hour) AS min_hour,
--     MAX(transaction_hour) AS max_hour,
--     COUNT(DISTINCT transaction_hour) AS unique_hours,
--     COUNT(*) AS total_rows
-- FROM fraud_transactions;
-- Business Question: Verify whether distance values were imported correctly.
-- SELECT
--     COUNT(*) AS total_rows,
--     COUNT(distance_km) AS valid_distance_rows,
--     MIN(distance_km) AS min_distance,
--     MAX(distance_km) AS max_distance,
--     ROUND(AVG(distance_km), 2) AS avg_distance
-- FROM fraud_transactions;

-- Business Question: Verify that no duplicate transactions were imported.
-- SELECT
--     COUNT(*) AS total_rows,
--     COUNT(DISTINCT CONCAT_WS('|',
--         transaction_date, category, amt, is_fraud,
--         distance_km, transaction_hour, amount_group,
--         time_group, transaction_month, day_of_week, dataset_split
--     )) AS unique_rows
-- FROM fraud_transactions;

-- Business Question: What is the total transaction volume, fraud count, and overall fraud rate?

--   
-- SELECT
--     COUNT(*) AS total_transactions,
--     SUM(is_fraud) AS fraud_transactions,
--     COUNT(*) - SUM(is_fraud) AS legitimate_transactions,
--     ROUND(AVG(is_fraud) * 100, 2) AS fraud_rate_percentage
-- FROM fraud_transactions;


-- Business Question: How does the fraud rate differ between training and testing datasets?

-- SELECT
--     dataset_split,
--     COUNT(*) AS total_transactions,
--     SUM(is_fraud) AS fraud_transactions,
--     ROUND(AVG(is_fraud) * 100, 2) AS fraud_rate_percentage
-- FROM fraud_transactions
-- GROUP BY dataset_split;

-- Business Question: Which transaction categories have the highest fraud rates?

-- SELECT
--     category,
--     COUNT(*) AS total_transactions,
--     SUM(is_fraud) AS fraud_transactions,
--     ROUND(AVG(is_fraud) * 100, 2) AS fraud_rate_percentage
-- FROM fraud_transactions
-- GROUP BY category
-- ORDER BY fraud_rate_percentage DESC;



-- Business Question: Which transaction hours have the highest fraud rates?

-- SELECT
--     transaction_hour,
--     COUNT(*) AS total_transactions,
--     SUM(is_fraud) AS fraud_transactions,
--     ROUND(AVG(is_fraud) * 100, 2) AS fraud_rate_percentage
-- FROM fraud_transactions
-- GROUP BY transaction_hour
-- ORDER BY fraud_rate_percentage DESC;

-- Business Question: Which days of the week have the highest fraud rates?

-- SELECT
--     day_of_week,
--     COUNT(*) AS total_transactions,
--     SUM(is_fraud) AS fraud_transactions,
--     ROUND(AVG(is_fraud) * 100, 2) AS fraud_rate_percentage
-- FROM fraud_transactions
-- GROUP BY day_of_week
-- ORDER BY fraud_rate_percentage DESC;


-- Business Question: Which months have the highest fraud rates?

-- SELECT
--     transaction_month,
--     COUNT(*) AS total_transactions,
--     SUM(is_fraud) AS fraud_transactions,
--     ROUND(AVG(is_fraud) * 100, 2) AS fraud_rate_percentage
-- FROM fraud_transactions
-- GROUP BY transaction_month
-- ORDER BY fraud_rate_percentage DESC;


-- Business Question: Which transaction amount groups have the highest fraud rates?

-- SELECT
--     amount_group,
--     COUNT(*) AS total_transactions,
--     SUM(is_fraud) AS fraud_transactions,
--     ROUND(AVG(is_fraud) * 100, 2) AS fraud_rate_percentage,
--     ROUND(AVG(amt), 2) AS average_transaction_amount
-- FROM fraud_transactions
-- GROUP BY amount_group
-- ORDER BY fraud_rate_percentage DESC;

-- Business Question: Compare transaction value associated with fraud and legitimate transactions.

-- SELECT
--     CASE
--         WHEN is_fraud = 1 THEN 'Fraud'
--         ELSE 'Legitimate'
--     END AS transaction_type,
--     COUNT(*) AS total_transactions,
--     ROUND(SUM(amt), 2) AS total_transaction_amount,
--     ROUND(AVG(amt), 2) AS average_transaction_amount,
--     ROUND(
--         SUM(amt) * 100 / (SELECT SUM(amt) FROM fraud_transactions),
--         2
--     ) AS amount_contribution_percentage
-- FROM fraud_transactions
-- GROUP BY is_fraud;



-- Business Question: How does fraud risk vary by transaction amount and time group?

-- SELECT
--     time_group,
--     amount_group,
--     COUNT(*) AS total_transactions,
--     SUM(is_fraud) AS fraud_transactions,
--     ROUND(AVG(is_fraud) * 100, 2) AS fraud_rate_percentage
-- FROM fraud_transactions
-- GROUP BY
--     time_group,
--     amount_group
-- ORDER BY
--     fraud_rate_percentage DESC;

-- Business Question: Compare overall fraud risk across transaction time groups.

-- SELECT
--     time_group,
--     COUNT(*) AS total_transactions,
--     SUM(is_fraud) AS fraud_transactions,
--     ROUND(AVG(is_fraud) * 100, 2) AS fraud_rate_percentage,
--     ROUND(AVG(amt), 2) AS average_transaction_amount
-- FROM fraud_transactions
-- GROUP BY time_group
-- ORDER BY fraud_rate_percentage DESC;





-- SELECT
--     COUNT(*) AS total_transactions,
--     SUM(CASE WHEN is_fraud = 1 THEN 1 ELSE 0 END) AS fraud_transactions,
--     SUM(CASE WHEN is_fraud = 0 THEN 1 ELSE 0 END) AS legitimate_transactions,
--     ROUND(
--         SUM(CASE WHEN is_fraud = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
--         2
--     ) AS fraud_rate_percent
-- FROM fraud_transactions;
-- SELECT
--     category,
--     COUNT(*) AS total_transactions,
--     SUM(CASE WHEN is_fraud = 1 THEN 1 ELSE 0 END) AS fraud_transactions,
--     ROUND(
--         SUM(CASE WHEN is_fraud = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
--         2
--     ) AS fraud_rate_percent
-- FROM fraud_transactions
-- GROUP BY category
-- ORDER BY fraud_rate_percent DESC;
-- SELECT
--     transaction_hour,
--     COUNT(*) AS total_transactions,
--     SUM(CASE WHEN is_fraud = 1 THEN 1 ELSE 0 END) AS fraud_transactions,
--     ROUND(
--         SUM(CASE WHEN is_fraud = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
--         2
--     ) AS fraud_rate_percent
-- FROM fraud_transactions
-- GROUP BY transaction_hour
-- ORDER BY transaction_hour;

--   SELECT
--  COUNT(*) AS total_transactions,
-- SUM(CASE WHEN is_fraud = 1 THEN 1 ELSE 0 END) AS fraud_transactions,
--   SUM(CASE WHEN is_fraud = 0 THEN 1 ELSE 0 END) AS legitimate_transactions,
--  ROUND(
--    SUM(CASE WHEN is_fraud = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
--   2
--    ) AS fraud_rate_percent
-- FROM fraud_transactions;


-- SELECT
--     category,
--     COUNT(*) AS total_transactions,
--     SUM(CASE WHEN is_fraud = 1 THEN 1 ELSE 0 END) AS fraud_transactions,
--     ROUND(
--         SUM(CASE WHEN is_fraud = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
--         2
--     ) AS fraud_rate_percent
-- FROM fraud_transactions
-- GROUP BY category
-- ORDER BY fraud_rate_percent DESC;

-- SELECT
--     transaction_hour,
--     COUNT(*) AS total_transactions,
--     SUM(CASE WHEN is_fraud = 1 THEN 1 ELSE 0 END) AS fraud_transactions,
--     ROUND(
--         SUM(CASE WHEN is_fraud = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
--         2
--     ) AS fraud_rate_percent
-- FROM fraud_transactions
-- GROUP BY transaction_hour
-- ORDER BY transaction_hour;

-- 3 
-- SELECT
--     day_of_week,
--     COUNT(*) AS total_transactions,
--     SUM(CASE WHEN is_fraud = 1 THEN 1 ELSE 0 END) AS fraud_transactions,
--     ROUND(
--         SUM(CASE WHEN is_fraud = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
--         2
--     ) AS fraud_rate_percent
-- FROM fraud_transactions
-- GROUP BY day_of_week
-- ORDER BY fraud_rate_percent DESC;-- 


-- SELECT
-- transaction_month,
--    COUNT(*) AS total_transactions,
--   SUM(CASE WHEN is_fraud = 1 THEN 1 ELSE 0 END) AS fraud_transactions,
--    ROUND(
--        SUM(CASE WHEN is_fraud = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
--        2
--    ) AS fraud_rate_percent
--  FROM fraud_transactions
--  GROUP BY transaction_month
-- ORDER BY transaction_month;

-- SELECT
--     ROUND(
--         SUM(CASE
--             WHEN is_fraud = 1 THEN amt
--             ELSE 0
--         END), 2
--     ) AS total_fraud_amount
-- FROM fraud_transactions;

-- SELECT
--     ROUND(SUM(amt), 2) AS total_amount,
--     ROUND(SUM(CASE WHEN is_fraud = 1 THEN amt ELSE 0 END), 2) AS fraud_amount,
--     ROUND(SUM(CASE WHEN is_fraud = 0 THEN amt ELSE 0 END), 2) AS legitimate_amount
-- FROM fraud_transactions;