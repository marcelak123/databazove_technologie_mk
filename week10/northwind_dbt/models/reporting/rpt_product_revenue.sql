SELECT p.product_id, p.product_name,
    SUM(f.quantity) AS quantity, SUM(f.revenue) AS revenue
FROM {{ ref('fact_order') }} f
JOIN {{ ref('dim_product') }} p ON p.product_id = f.product_id
GROUP BY p.product_id, p.product_name
