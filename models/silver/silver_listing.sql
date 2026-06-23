{{
  config(
    materialized = 'incremental',
    unique_key = 'LISTING_ID',
    )
}}


select LISTING_ID,
       HOST_ID,
       PROPERTY_TYPE,
       ROOM_TYPE,
       {{tag('PRICE_PER_NIGHT')}} as TAGG,
       CITY,
       COUNTRY,
       ACCOMMODATES,
       BEDROOMS,
       PRICE_PER_NIGHT,
       BATHROOMS,
       CREATED_AT

from {{ref('bronze_listing')}}       
