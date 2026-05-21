CREATE OR REPLACE VIEW user_transaction_features AS

SELECT
    t.user_id,

    COUNT(*) AS transaction_count,
    SUM(t.amount) AS total_spend,

    CASE
        WHEN COUNT(*) > 0 THEN 1
        ELSE 0
    END AS has_transaction_flag

FROM card_transactions t

GROUP BY t.user_id;