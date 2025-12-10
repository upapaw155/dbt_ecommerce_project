{{ config(
    schema = 'STAGING',
    materialized = 'view'
) }}

WITH src AS (

    SELECT
        PAYMENT_ID,
        ORDER_ID,
        PAYMENT_DATE::TIMESTAMP_NTZ     AS PAYMENT_DATE,
        PAYMENT_STATUS,
        PAYMENT_METHOD,
        AMOUNT::FLOAT                   AS AMOUNT,
        CURRENCY,
        CREATED_AT::TIMESTAMP_NTZ       AS CREATED_AT,
        UPDATED_AT::TIMESTAMP_NTZ       AS UPDATED_AT
    FROM {{ source('raw', 'payments_raw') }}

)

SELECT * FROM src
