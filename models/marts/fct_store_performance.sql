with orders as (select * from {{ ref("stg_jaffle_shop__orders") }}),

order_items as (select * from {{ ref("stg_jaffle_shop__order_items") }}),

store_performance as (

    select
        daily_orders.date_day,
        daily_orders.store_id,
        daily_orders.order_count,
        daily_orders.revenue,
        coalesce(daily_items.items_sold, 0) as items_sold

    from (
        select
            ordered_at as date_day,
            store_id,
            count(*) as order_count,
            sum(total_amount) as revenue
        from orders
        group by 1, 2
    ) as daily_orders

    left join (
        select
            orders.ordered_at as date_day,
            orders.store_id,
            count(*) as items_sold
        from order_items
        inner join orders on order_items.order_id = orders.order_id
        group by 1, 2
    ) as daily_items
        on daily_orders.date_day = daily_items.date_day
        and daily_orders.store_id = daily_items.store_id

)

select * from store_performance
