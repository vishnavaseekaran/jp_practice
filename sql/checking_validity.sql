CREATE OR REPLACE VIEW transaction_validation AS

SELECT
    e.user_id,
    e.issue_date,
    e.activation_date,
    t.transaction_date,
    e.variant, 
    


    CASE
        WHEN e.activation_date IS NOT NULL
         AND e.issue_date IS NOT NULL
         AND e.activation_date < e.issue_date
        THEN 1
        ELSE 0
    END AS activation_before_issuance_flag,

    CASE
        WHEN t.transaction_date IS NOT NULL
         AND e.activation_date IS NOT NULL
         AND t.transaction_date < e.activation_date
        THEN 1
        ELSE 0
    END AS transaction_before_activation_flag,

    CASE
        WHEN t.transaction_date IS NOT NULL
         AND e.issue_date IS NOT NULL
         AND t.transaction_date < e.issue_date
        THEN 1
        ELSE 0
    END AS transaction_before_issuance_flag,

    CASE
        WHEN t.transaction_date IS NOT NULL
         AND e.activation_date IS NULL
        THEN 1
        ELSE 0
    END AS transaction_without_activation_flag

FROM experiment_7d e

LEFT JOIN card_transactions t
    ON e.user_id = t.user_id;