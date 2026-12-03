select
    row_number() over (order by employee_id) as employee_key,
    employee_id,
    company,
    last_name,
    first_name,
    trim(coalesce(first_name, '') || ' ' || coalesce(last_name, '')) as full_name,
    email_address,
    job_title,
    business_phone,
    address,
    city,
    state_province,
    zip_postal_code,
    country_region
from {{ ref('stg_employees') }}