select
    id as order_id,
    customer_id as customer_id,
    order_date::date as order_date,
    status::string as order_status,
    amount::float as order_amount
from {{ source('raw_retail', 'orders') }}
