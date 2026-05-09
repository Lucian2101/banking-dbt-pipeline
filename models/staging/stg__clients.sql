WITH source AS (
    select * from {{ source('banking_raw','raw_clients')}}
),

renamed AS (
    SELECT
        CLIENT_ID AS client_id,
        FIRST_NAME AS first_name,
        LAST_NAME AS last_name,
        TRIM(CONCAT(FIRST_NAME, ' ',LAST_NAME)) AS full_name,
        TRY_TO_DATE(BIRTH_DATE) AS birth_date,
        EXTRACT(YEAR FROM TRY_TO_DATE(BIRTH_DATE))::INT AS birth_year,
        DATEDIFF('year',TRY_TO_DATE(BIRTH_DATE),CURRENT_DATE()) >= 18 AS is_adult,
        LOWER(TRIM(SEGMENT)) AS client_segment,
        PHONE AS phone,
        LOWER(TRIM(EMAIL)) AS email,
        _FIVETRAN_SYNCED AS _loaded_at
        FROM source
        WHERE CLIENT_ID IS NOT NULL
)
SELECT * FROM renamed