{{
  config(
    materialized = 'incremental',
    unique_key = 'HOST_ID',
    )
}}

select HOST_ID,
       HOST_NAME,
       HOST_SINCE,
       IS_SUPERHOST AS IS_SUPERHOST,
       RESPONSE_RATE,
       case
           when RESPONSE_RATE > 95 then 'VERY_GOOD'
           WHEN RESPONSE_RATE > 80 then 'GOOD'
           WHEN RESPONSE_RATE > 60 then  'FAIR'
           else 'POOR'
        end AS RESPONSE_RATE_QUALITY,
        CREATED_AT
from {{ref('bronze_hosts') }}   