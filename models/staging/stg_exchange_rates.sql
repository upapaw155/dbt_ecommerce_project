{{ config(
    schema = 'STAGING',
    materialized = 'view'
) }}

WITH src AS (

    SELECT
        RATE_DATE::DATE              AS RATE_DATE,
        FROM_CURRENCY,
        TO_CURRENCY,
        RATE::FLOAT                  AS RATE,
        CREATED_AT::TIMESTAMP_NTZ    AS CREATED_AT
    FROM {{ source('raw', 'exchange_rates_raw') }}

)

SELECT * FROM src
