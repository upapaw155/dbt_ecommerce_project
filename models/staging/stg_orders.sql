{{ config(
    schema = 'STAGING',
    materialized = 'view'
) }}

WITH src AS (

    SELECT
        ORDER_ID,
        CUSTOMER_ID,
        ORDER_STATUS,
        ORDER_DATE::TIMESTAMP_NTZ      AS ORDER_DATE,
        ORDER_CHANNEL,
        SHIPPING_COUNTRY,
        SHIPPING_CITY,
        PAYMENT_METHOD,
        TOTAL_AMOUNT::FLOAT            AS TOTAL_AMOUNT,
        CURRENCY,
        CREATED_AT::TIMESTAMP_NTZ      AS CREATED_AT,
        UPDATED_AT::TIMESTAMP_NTZ      AS UPDATED_AT
    FROM {{ source('raw', 'orders_raw') }}

)

SELECT * FROM src
