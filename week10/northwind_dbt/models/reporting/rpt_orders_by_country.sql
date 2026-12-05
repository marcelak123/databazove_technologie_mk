SELECT co.country, COUNT(DISTINCT f.order_id) AS order_count,
    SUM(f.revenue) AS revenue
FROM {{ ref('fact_order') }} f
JOIN {{ ref('dim_customer') }} c ON c.customer_id = f.customer_id
JOIN {{ ref('sdim_customer_country') }} co ON co.country_id = c.country_id
GROUP BY co.country
