-- Part E.3 — Pertumbuhan revenue month-over-month pakai LAG().
with monthly as (
    select
        d.ym,
        sum(f.total_amount) as revenue
    from {{ ref('fact_sales') }} f
    join {{ ref('dim_date') }}   d on f.date_key = d.date_key
    group by d.ym
),

with_previous as (
    select
        ym,
        revenue,
        lag(revenue) over (order by ym) as prev_revenue
    from monthly
)

select
    ym,
    revenue,
    prev_revenue,
    revenue - prev_revenue as revenue_diff,
    case
        when prev_revenue is null or prev_revenue = 0 then null
        else round((revenue - prev_revenue) * 100.0 / prev_revenue, 2)
    end as growth_pct
from with_previous
order by ym
