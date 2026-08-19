select
    ordered_at as date_day,
    count(*) as order_count

from {{ ref("stg_jaffle_shop__orders") }}

group by 1
order by 1
