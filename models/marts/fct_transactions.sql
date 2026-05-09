{{ config(
    materialized='incremental',
    unique_key='transaction_id',
    incremental_strategy='merge',
    cluster_by=['transaction_date']
) }}

WITH transactions AS (
    SELECT * FROM {{ ref('stg__transactions') }}
),

accounts AS (
    SELECT * FROM {{ ref('stg__accounts') }}
),

clients AS (
    SELECT * FROM {{ ref('dim_clients') }}
),

final AS (
    SELECT
        t.transaction_id,
        t.account_id,
        a.client_id,
        t.transaction_date,
        t.amount,
        t.is_credit,
        t.transaction_type,
        a.account_type,
        c.client_segment,
        c.full_name         AS client_name,
        t._loaded_at,
        CURRENT_TIMESTAMP() AS _dbt_updated_at
    FROM transactions t
    LEFT JOIN accounts a ON t.account_id = a.account_id
    LEFT JOIN clients c ON a.client_id = c.client_id
)

SELECT * FROM final

{% if is_incremental() %}
WHERE _loaded_at > (
    SELECT COALESCE(MAX(_loaded_at), '1900-01-01') 
    FROM {{ this }}
)
{% endif %}