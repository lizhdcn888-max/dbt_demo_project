
{{ config(
    database='analytics_dev',
    schema='public',
    materialized='table'
) }}

with customers as (
    select * from {{ ref('stg_customers') }}
),

orders as (
    select * from {{ ref('stg_orders') }}
)

select
    o.order_id,
    o.customer_id,
    c.first_name,
    c.last_name,
    o.order_date,
    o.order_status,
    o.order_amount
from orders o
left join customers c on o.customer_id = c.customer_id
