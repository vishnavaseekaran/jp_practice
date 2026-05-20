CREATE OR REPLACE VIEW experiment_7d AS

SELECT
    a.user_id,
    a.variant,
    i.issue_date,
    ac.activation_date,

    CAST(
        ac.activation_date - i.issue_date
        AS INTEGER
    ) AS days_to_activation,

    CASE
        WHEN ac.activation_date IS NOT NULL AND
         ac.activation_date - i.issue_date <= 7
        THEN 1
        ELSE 0
    END AS activated_7d

FROM experiment_assignment a
LEFT JOIN card_issuance i
    ON a.user_id = i.user_id

LEFT JOIN card_activation ac
    ON a.user_id = ac.user_id;