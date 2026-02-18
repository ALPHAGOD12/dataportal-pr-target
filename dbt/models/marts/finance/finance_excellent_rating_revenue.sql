-- Total revenue from products with Excellent rating tier
with excellent_products as (
    select
        product_id,
        product_name,
        product_category,
        unit_price,
        rating_tier,
        avg_rating,
        review_count,
        total_units_sold,
        product_total_revenue,
        product_gross_profit
    from {{ ref('dim_products') }}
    where rating_tier = 'Excellent'
),

final as (
    select
        count(distinct product_id) as excellent_product_count,
        sum(product_total_revenue) as total_revenue_excellent_ratings,
        sum(product_gross_profit) as total_gross_profit_excellent_ratings,
        sum(total_units_sold) as total_units_sold_excellent_ratings,
        avg(avg_rating) as avg_rating_excellent_products,
        sum(review_count) as total_reviews_excellent_products
    from excellent_products
)

select * from final