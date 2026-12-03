with date_spine as (
    select
        unnest(generate_series(date '1996-01-01', date '2030-12-31', interval '1 day'))::date as full_date
)
select
    cast(strftime(full_date, '%Y%m%d') as integer) as date_key,
    full_date,
    extract(year from full_date)::integer as year,
    extract(quarter from full_date)::integer as quarter,
    extract(month from full_date)::integer as month,
    strftime(full_date, '%B') as month_name,
    extract(day from full_date)::integer as day,
    extract(dayofweek from full_date)::integer as day_of_week,
    strftime(full_date, '%A') as day_name,
    case when extract(dayofweek from full_date) in (0, 6) then true else false end as is_weekend
from date_spine