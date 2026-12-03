select
    row_number() over (order by shipper_id) as shipper_sk,
    shipper_id,
    shipper_company,
    last_name,
    first_name,
    email_address,
    job_title,
    business_phone,
    address,
    city,
    state_province,
    zip_postal_code,
    country_region
from {{ ref('stg_shippers') }}
