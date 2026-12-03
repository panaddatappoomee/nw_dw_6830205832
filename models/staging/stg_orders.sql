select
    'current' as source_system,
    id as order_id,
    employee_id,
    customer_id,
    cast(
        coalesce(
            try_strptime(split_part(cast(order_date as varchar), ' ', 1), '%m/%d/%Y'),
            try_strptime(split_part(cast(order_date as varchar), ' ', 1), '%m/%d/%y')
        ) as date
    ) as order_date,
    cast(
        coalesce(
            try_strptime(split_part(cast(shipped_date as varchar), ' ', 1), '%m/%d/%Y'),
            try_strptime(split_part(cast(shipped_date as varchar), ' ', 1), '%m/%d/%y')
        ) as date
    ) as shipped_date,
    shipper_id,
    ship_name,
    ship_address,
    ship_city,
    ship_state_province,
    ship_zip_postal_code,
    ship_country_region,
    shipping_fee,
    taxes,
    payment_type,
    cast(
        coalesce(
            try_strptime(split_part(cast(paid_date as varchar), ' ', 1), '%m/%d/%Y'),
            try_strptime(split_part(cast(paid_date as varchar), ' ', 1), '%m/%d/%y')
        ) as date
    ) as paid_date,
    notes,
    tax_rate,
    tax_status_id,
    status_id as order_status_id
from {{ source('raw', 'orders') }}