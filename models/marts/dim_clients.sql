{{ config(materialized='table') }}

SELECT
    client_id,
    first_name,
    last_name,
    full_name,
    birth_date,
    birth_year,
    is_adult,
    client_segment,
    phone,
    email
FROM {{ ref('stg__clients') }}