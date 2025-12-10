{{ config(
    schema = 'STAGING',
    materialized = 'view'
) }}

WITH src AS (

    SELECT
        CUSTOMER_ID,
        FIRST_NAME,
        LAST_NAME,
        EMAIL,
        PHONE,
        SIGNUP_DATE::DATE                 AS SIGNUP_DATE,
        COUNTRY_CODE,
        CITY,
        POSTAL_CODE,
        MARKETING_OPT_IN,
        CREATED_AT::TIMESTAMP_NTZ         AS CREATED_AT,
        UPDATED_AT::TIMESTAMP_NTZ         AS UPDATED_AT
    FROM {{ source('raw', 'customers_raw') }}

)

SELECT * FROM src
