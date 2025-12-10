{{ config(
    schema = 'STAGING',
    materialized = 'view'
) }}

WITH src AS (

    SELECT
        PRODUCT_ID,
        PRODUCT_NAME,
        CATEGORY,
        SUB_CATEGORY,
        BRAND,
        LIST_PRICE::FLOAT            AS LIST_PRICE,
        CURRENCY,
        IS_ACTIVE,
        CREATED_AT::TIMESTAMP_NTZ    AS CREATED_AT,
        UPDATED_AT::TIMESTAMP_NTZ    AS UPDATED_AT
    FROM {{ source('raw', 'products_raw') }}

)

SELECT * FROM src