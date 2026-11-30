-- Part E.4 — Pelanggan dengan total belanja tertinggi.
select
    c.customer_id,
    c.customer_name,
    c.region,
    count(distinct f.order_id) as total_orders,
    sum(f.quantity)            as total_units,
    sum(f.total_amount)        as total_spending,
    round(sum(f.total_amount) / count(distinct f.order_id), 2) as avg_order_value
from {{ ref('fact_sales') }}   f
join {{ ref('dim_customer') }} c on f.customer_id = c.customer_id
group by c.customer_id, c.customer_name, c.region
order by total_spending desc
