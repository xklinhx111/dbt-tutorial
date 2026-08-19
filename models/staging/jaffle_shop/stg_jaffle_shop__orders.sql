with source as (select * from {{ source("jaffle_shop", "orders") }}),

cleaned as (

    select
      id as order_id,
      customer as customer_id,
      date(ordered_at) as ordered_at,
      store_id,
      subtotal as net_amount,
      tax_paid as tax_amount,
      order_total as total_amount

    from source

)

select * from cleaned