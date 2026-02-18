-- Test model: aggregated revenue by product category
with category_revenue as (
    select
        product_category,
        count(distinct product_id) as product_count,
        sum(product_total_revenue) as total_revenue,
        avg(avg_rating) as avg_category_rating
    from {{ ref('dim_products') }}
    group by product_category
)

select * from category_revenue
