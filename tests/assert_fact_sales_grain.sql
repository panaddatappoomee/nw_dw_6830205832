select
    source_system,
    order_id,
    order_detail_id,
    count(*) as row_count
from {{ ref('fact_sales') }}
group by 1, 2, 3
having count(*) > 1
