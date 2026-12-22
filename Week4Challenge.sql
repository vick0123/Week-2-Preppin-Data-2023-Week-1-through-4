-- Preppin' Data 2023 | Week 04

-- 1. Union all monthly tables
WITH CTE AS (
    SELECT *, 'pd2023_wk04_january' AS tablename FROM pd2023_wk04_january
    UNION ALL
    SELECT *, 'pd2023_wk04_february' AS tablename FROM pd2023_wk04_february
    UNION ALL
    SELECT *, 'pd2023_wk04_march' AS tablename FROM pd2023_wk04_march
    UNION ALL
    SELECT *, 'pd2023_wk04_april' AS tablename FROM pd2023_wk04_april
    UNION ALL
    SELECT *, 'pd2023_wk04_may' AS tablename FROM pd2023_wk04_may
    UNION ALL
    SELECT *, 'pd2023_wk04_june' AS tablename FROM pd2023_wk04_june
    UNION ALL
    SELECT *, 'pd2023_wk04_july' AS tablename FROM pd2023_wk04_july
    UNION ALL
    SELECT *, 'pd2023_wk04_august' AS tablename FROM pd2023_wk04_august
    UNION ALL
    SELECT *, 'pd2023_wk04_september' AS tablename FROM pd2023_wk04_september
    UNION ALL
    SELECT *, 'pd2023_wk04_october' AS tablename FROM pd2023_wk04_october
    UNION ALL
    SELECT *, 'pd2023_wk04_november' AS tablename FROM pd2023_wk04_november
    UNION ALL
    SELECT *, 'pd2023_wk04_december' AS tablename FROM pd2023_wk04_december
),

-- 2. Create joining date and prepare demographic fields
PRE_PIVOT AS (
    SELECT
        id,
        DATE_FROM_PARTS(
            2023,
            DATE_PART('month', DATE(SPLIT_PART(tablename, '_', 3), 'MMMM')),
            joining_day
        ) AS joining_date,
        demographic,
        value
    FROM CTE
),

-- 3. Pivot demographics and rank customers by joining date
POST_PIVOT AS (
    SELECT
        id,
        joining_date,
        ethnicity,
        account_type,
        date_of_birth::DATE AS date_of_birth,
        ROW_NUMBER() OVER (
            PARTITION BY id
            ORDER BY joining_date ASC
        ) AS rn
    FROM PRE_PIVOT
    PIVOT (
        MAX(value)
        FOR demographic IN ('Ethnicity', 'Account Type', 'Date of Birth')
    ) AS P (
        id,
        joining_date,
        ethnicity,
        account_type,
        date_of_birth
    )
)

-- 4. Keep each customer's earliest joining date
SELECT
    id,
    joining_date,
    account_type,
    date_of_birth,
    ethnicity
FROM POST_PIVOT
WHERE rn = 1;