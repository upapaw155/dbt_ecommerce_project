{{ config(
    schema = 'STAGING',
    materialized = 'view'
) }}

WITH src AS (

    SELECT
        COUNTRY_CODE,
        COUNTRY_NAME,
        REGION_NAME,
        CREATED_AT::TIMESTAMP_NTZ AS CREATED_AT
    FROM {{ source('raw', 'country_ref_raw') }}

)

SELECT * FROM src
