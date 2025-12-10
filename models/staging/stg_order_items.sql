{{ config(
    schema = 'STAGING',
    materialized = 'view'
) }}

WITH src AS (

    SELECT
        ORDER_ITEM_ID,
        ORDER_ID,
        PRODUCT_ID,
        QUANTITY::NUMBER                AS QUANTITY,
        UNIT_PRICE::FLOAT               AS UNIT_PRICE,
        DISCOUNT_AMOUNT::FLOAT          AS DISCOUNT_AMOUNT,
        TAX_AMOUNT::FLOAT               AS TAX_AMOUNT,
        LINE_TOTAL_AMOUNT::FLOAT        AS LINE_TOTAL_AMOUNT,
        CREATED_AT::TIMESTAMP_NTZ       AS CREATED_AT,
        UPDATED_AT::TIMESTAMP_NTZ       AS UPDATED_AT
    FROM {{ source('raw', 'order_items_raw') }}

)

SELECT * FROM src