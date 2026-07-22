{{
    config(
        materialized='incremental',
        incremental_strategy='append'
    )

}}

with customers as (
    select * from {{ ref('stg_customers') }}
),

orders as (
    select * from {{ ref('stg_orders') }}
)

select
    --   Changed alias to 'order_key' and removed table prefix inside the key generator
    {{ dbt_utils.generate_surrogate_key(['o.order_id', 'o.customer_id']) }} as order_key,
    o.order_id,
    o.customer_id,
    c.first_name,
    c.last_name,
    o.order_date,
    o.order_status,
    o.order_amount,
    current_timestamp() as load_dtm
from orders o
left join customers c on o.customer_id = c.customer_id
