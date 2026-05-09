{{ config(materialized='table') }}

SELECT
    account_id,
    client_id,
    account_type,
    balance,
    open_date,
    is_active,
    DATEDIFF('day', open_date, CURRENT_DATE()) AS account_age_days
FROM {{ ref('stg__accounts') }}