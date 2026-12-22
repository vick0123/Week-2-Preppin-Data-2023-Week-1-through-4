
-- Preppin' Data 2023 | Week 02
-- Construct International Bank Account Numbers (IBANs)

SELECT
    T.transaction_id,
    'GB' || T.check_digits ||
    S.swift_code ||
    REPLACE(T.sort_code, '-', '') ||
    T.account_number AS iban

FROM pd2023_wk02_transactions AS T

INNER JOIN pd2023_wk02_swift_codes AS S
    ON T.bank = S.bank;


