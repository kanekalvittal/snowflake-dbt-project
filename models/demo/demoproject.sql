
{{
  config(
    materialized = 'view',
    )
}}
select * from listings
