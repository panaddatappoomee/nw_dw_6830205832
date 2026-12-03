select
    row_number() over (order by p.product_id) as product_sk,
    p.product_id,
    p.product_code,
    p.product_name,
    p.description,
    p.standard_cost,
    p.list_price,
    p.reorder_level,
    p.target_level,
    p.quantity_per_unit,
    p.discontinued,
    p.minimum_reorder_quantity,
    p.category,
    p.supplier_id,
    s.supplier_company,
    s.city as supplier_city,
    s.state_province as supplier_state_province,
    s.country_region as supplier_country_region
from {{ ref('stg_products') }} p
left join {{ ref('stg_suppliers') }} s
    on p.supplier_id = s.supplier_id


