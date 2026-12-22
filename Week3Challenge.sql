-- Preppin' Data 2023 | Week 03

-- 1. Summarise DSB transactions by quarter and transaction type
WITH CTE AS (
    SELECT
        CASE
            WHEN online_or_in_person = 1 THEN 'Online'
            WHEN online_or_in_person = 2 THEN 'In-Person'
        END AS online_in_person,
        DATE_PART('quarter', DATE(transaction_date, 'dd/MM/yyyy HH24:MI:SS')) AS quarter,
        SUM(value) AS total_value
    FROM pd2023_wk01
    WHERE SPLIT_PART(transaction_code, '-', 1) = 'DSB'
    GROUP BY 1, 2
)

-- 2. Unpivot targets and join to transaction totals
SELECT
    V.online_in_person,
    REPLACE(T.quarter, 'Q', '')::INT AS quarter,
    V.total_value,
    T.target,
    V.total_value - T.target AS variance_from_target
FROM pd2023_wk03_targets AS T
UNPIVOT (target FOR quarter IN (Q1, Q2, Q3, Q4))
INNER JOIN CTE AS V
    ON T.online_or_in_person = V.online_in_person
    AND REPLACE(T.quarter, 'Q', '')::INT = V.quarter;
