WITH returns as
(
    select 
        sales_id,
        product_sk,
        store_sk,
        {{ multiply('returned_qty','refund_amount') }} as calculated_gross_returned_amount,
        date_sk,
        returned_qty,
        return_reason,
        refund_amount
    from    
        {{ ref('bronze_returns') }}
),

product as
(
    select
        product_sk,
        category
    from
        {{ ref('bronze_product')}}
),

store as
(
    select 
        store_sk,
        store_code,
        city,
        state_province,
        region,
        country,
        open_date,
        sq_ft
    from 
        {{ ref('bronze_store')}}
)

SELECT 
    returns.sales_id,
    returns.returned_qty,
    returns.return_reason,
    returns.refund_amount,
    product.category,
    store.store_code,
    store.city,
    store.state_province,
    store.region,
    store.country,
    store.open_date,
    store.sq_ft
FROM
    returns
join
    product ON returns.product_sk = product.product_sk
join
    store ON returns.store_sk = store.store_sk