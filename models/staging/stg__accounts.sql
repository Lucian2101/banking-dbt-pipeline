WITH source as (
    SELECT * FROM {{ source('banking_raw','raw_accounts')}}
),
renamed AS (
    SELECT
        ACCOUNT_ID AS account_id,
        CLIENT_ID AS client_id,

        CASE LOWER(TRIM(ACCOUNT_TYPE_RAW))
            WHEN 'curent' THEN 'current'
            WHEN 'term_deposit'     THEN 'term_deposit'
            WHEN 'demand_deposit'   THEN 'demand_deposit'
            ELSE 'unknown'
        END AS account_type,

        COALESCE(BALANCE,0)::NUMBER(18,2) AS balance,
        TRY_TO_DATE(OPEN_DATE) AS open_date,
        STATUS_RAW::BOOLEAN AS is_active,
        _FIVETRAN_SYNCED AS _loaded_at
    FROM source
    WHERE ACCOUNT_ID IS NOT NULL
)
SELECT * FROM renamed