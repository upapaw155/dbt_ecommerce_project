{{ config(
    schema = 'STAGING',
    materialized = 'view'
) }}

WITH src AS (

    SELECT
        EVENT_ID,
        CUSTOMER_ID,
        EVENT_TYPE,
        EVENT_TIMESTAMP::TIMESTAMP_NTZ    AS EVENT_TIMESTAMP,
        PAGE_URL,
        DEVICE_TYPE,
        COUNTRY,
        PARSE_JSON(RAW_EVENT)             AS RAW_EVENT,
        CREATED_AT::TIMESTAMP_NTZ         AS CREATED_AT
    FROM {{ source('raw', 'web_events_raw') }}

),

flattened AS (
    SELECT
        *,
        RAW_EVENT:referrer::STRING        AS REFERRER,
        RAW_EVENT:session_id::STRING      AS SESSION_ID,
        RAW_EVENT:browser::STRING         AS BROWSER,
        RAW_EVENT:os::STRING              AS OS
    FROM src
)

SELECT * FROM flattened
