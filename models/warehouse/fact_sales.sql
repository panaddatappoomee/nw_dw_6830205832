with all_orders as (
    select
        source_system,
        order_id,
        customer_id,
        employee_id,
        shipper_id,
        order_date,
        shipped_date,
        paid_date,
        cast(shipping_fee as double) as shipping_fee,
        taxes,
        payment_type,
        order_status_id
    from {{ ref('stg_orders') }}

    union all

    select
        source_system,
        order_id,
        customer_id,
        employee_id,
        shipper_id,
        order_date,
        shipped_date,
        paid_date,
        cast(shipping_fee as double) as shipping_fee,
        taxes,
        payment_type,
        order_status_id
    from {{ ref('stg_legacy_orders') }}
),

all_order_details as (
    select
        source_system,
        order_detail_id,
        order_id,
        product_id,
        quantity,
        cast(unit_price as double) as unit_price,
        cast(discount as double) as discount,
        status_id as detail_status_id,
        date_allocated
    from {{ ref('stg_order_details') }}

    union all

    select
        source_system,
        order_detail_id,
        order_id,
        product_id,
        quantity,
        cast(unit_price as double) as unit_price,
        cast(discount as double) as discount,
        status_id as detail_status_id,
        date_allocated
    from {{ ref('stg_legacy_order_details') }}
)

select
    row_number() over (
        order by d.source_system, d.order_id, d.order_detail_id
    ) as sales_sk,
    d.source_system,
    d.order_id,
    d.order_detail_id,
    dc.customer_sk,
    de.employee_sk,
    dp.product_sk,
    ds.shipper_sk,
    dd_order.date_sk as order_date_sk,
    dd_ship.date_sk as shipped_date_sk,
    dd_paid.date_sk as paid_date_sk,
    d.quantity,
    d.unit_price,
    d.discount,
    round(d.quantity * d.unit_price * (1 - coalesce(d.discount, 0)), 2) as line_total,
    o.shipping_fee,
    o.payment_type,
    o.order_status_id
from all_order_details d
inner join all_orders o
    on d.source_system = o.source_system
    and d.order_id = o.order_id
left join {{ ref('dim_customer') }} dc
    on o.customer_id = dc.customer_id
left join {{ ref('dim_employee') }} de
    on o.employee_id = de.employee_id
left join {{ ref('dim_product') }} dp
    on d.product_id = dp.product_id
left join {{ ref('dim_shipper') }} ds
    on o.shipper_id = ds.shipper_id
left join {{ ref('dim_date') }} dd_order
    on o.order_date = dd_order.full_date
left join {{ ref('dim_date') }} dd_ship
    on o.shipped_date = dd_ship.full_date
left join {{ ref('dim_date') }} dd_paid
    on o.paid_date = dd_paid.full_date
