-- Preppin' Data 2023 | Week 01
-- Bank Transaction Analysis


-- 1. Total Transaction Value by Bank

SELECT
    SPLIT_PART(transaction_code, '-', 1) AS bank,
    SUM(value) AS total_value
FROM pd2023_wk01
GROUP BY bank
ORDER BY total_value DESC;


-- 2. Total Transaction Value by Bank, Day and Type

SELECT
    SPLIT_PART(transaction_code, '-', 1) AS bank,
    DAYNAME(TO_TIMESTAMP_NTZ(transaction_date, 'DD/MM/YYYY HH24:MI:SS')) AS day_of_week,
    CASE
        WHEN online_or_in_person = 1 THEN 'Online'
        WHEN online_or_in_person = 2 THEN 'In-Person'
    END AS transaction_type,
    SUM(value) AS total_value
FROM pd2023_wk01
GROUP BY bank, day_of_week, transaction_type
ORDER BY bank, day_of_week, transaction_type;


-- 3. Total Transaction Value by Bank and Customer

SELECT
    SPLIT_PART(transaction_code, '-', 1) AS bank,
    customer_code,
    SUM(value) AS total_value
FROM pd2023_wk01
GROUP BY bank, customer_code
ORDER BY bank, customer_code;
