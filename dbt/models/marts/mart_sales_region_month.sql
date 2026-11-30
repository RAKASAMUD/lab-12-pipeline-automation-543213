-- Part E.1 — Penjualan per region per bulan.
-- Join fact_sales ke dim_customer (ambil region) dan dim_date (ambil bulan).
select
    c.region,
    d.ym,
    count(distinct f.order_id) as total_orders,
    sum(f.quantity)            as units_sold,
    sum(f.total_amount)        as revenue
from {{ ref('fact_sales') }}   f
join {{ ref('dim_customer') }} c on f.customer_id = c.customer_id
join {{ ref('dim_date') }}     d on f.date_key    = d.date_key
group by c.region, d.ym
order by c.region, d.ym
