WITH source AS (
    SELECT * FROM {{ source('banking_raw','raw_transactions')}}
),
renamed AS (
    SELECT
        TRANSACTION_ID as transaction_id,
        ACCOUNT_ID as account_id,
        ABS(AMOUNT)::NUMBER(18,2) AS amount,
        CASE UPPER(TRIM(TRANSACTION_TYPE))
            WHEN 'C' THEN 'credit'
            WHEN 'D' THEN 'debit'
            ELSE 'unknown'
        END AS transaction_type,
        CASE UPPER(TRIM(TRANSACTION_TYPE))
            WHEN 'C' THEN TRUE
            ELSE FALSE
        END AS is_credit,
        TRY_TO_DATE(TRANSACTION_DATE) AS transaction_date,
        COALESCE(DESCRIPTION, 'N/A') AS description,
        _FIVETRAN_SYNCED as _loaded_at
        FROM source
        WHERE ACCOUNT_ID IS NOT NULL
        AND UPPER(TRIM(TRANSACTION_TYPE)) IN ('C','D')
)
SELECT * FROM renamed