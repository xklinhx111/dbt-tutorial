with source as (select * from {{ source("jaffle_shop", "stores") }}),

renamed as (
    select
        id as store_id,
        name as store_name,
        date(opened_at) as opened_at,
        tax_rate
    from source
)

select * from renamed