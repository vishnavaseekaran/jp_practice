CREATE OR REPLACE VIEW experiment_analysis AS
SELECT
    e.user_id,
    e.variant,
    e.issue_date,
    e.activation_date,

    f.transaction_count,
    f.total_spend,
    f.has_transaction_flag

FROM experiment_7d e
LEFT JOIN user_transaction_features f
    ON e.user_id = f.user_id;