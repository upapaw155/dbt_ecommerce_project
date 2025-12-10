{{ config(
    schema = 'STAGING',
    materialized = 'view'
) }}

WITH src AS (

    SELECT
        CAMPAIGN_ID,
        CAMPAIGN_NAME,
        CHANNEL,
        DATE::DATE                    AS SPEND_DATE,
        SPEND_AMOUNT::FLOAT           AS SPEND_AMOUNT,
        CURRENCY,
        IMPRESSIONS::NUMBER           AS IMPRESSIONS,
        CLICKS::NUMBER                AS CLICKS,
        CREATED_AT::TIMESTAMP_NTZ     AS CREATED_AT,
        UPDATED_AT::TIMESTAMP_NTZ     AS UPDATED_AT
    FROM {{ source('raw', 'mktg_spend_raw') }}

)

SELECT * FROM src