{{ config(materialized='table') }}

WITH base AS (
    SELECT * FROM {{ ref('fct_transactions') }}
    WHERE transaction_date IS NOT NULL
),

aggregated AS (
    SELECT
        client_id,
        client_name,
        client_segment,
        DATE_TRUNC('month', transaction_date) AS month,
        SUM(CASE WHEN is_credit THEN amount ELSE 0 END)      AS total_credit,
        SUM(CASE WHEN NOT is_credit THEN amount ELSE 0 END)  AS total_debit,
        SUM(CASE WHEN is_credit THEN amount ELSE -amount END) AS net_flow,
        COUNT(*)                                              AS nr_transactions,
        AVG(amount)                                           AS avg_transaction
    FROM base
    GROUP BY 1, 2, 3, 4
)

SELECT
    *,
    RANK() OVER (PARTITION BY month ORDER BY net_flow DESC) AS rank_by_net_flow
FROM aggregated
ORDER BY month DESC, rank_by_net_flow