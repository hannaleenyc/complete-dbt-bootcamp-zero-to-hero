{{ config(
    materialized='table',
)}}

WITH fct_reviews as (
    select * from {{ ref('fct_reviews') }}
),
full_moon_dates as (
    select * from {{ ref('seed_full_moon_dates') }}
)
SELECT 
    r.*, 
    CASE 
        WHEN fm.full_moon_date is null then 'not full moon' 
        else 'full moon'
     END AS is_full_moon
from 
fct_reviews r
LEFT JOIN full_moon_dates fm on (r.review_date = dateadd(day, 1, fm.full_moon_date))