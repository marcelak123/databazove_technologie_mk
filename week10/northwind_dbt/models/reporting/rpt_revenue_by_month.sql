SELECT DATE_TRUNC('month', d.order_date)::DATE AS order_month,
    SUM(f.revenue) AS revenue, COUNT(DISTINCT f.order_id) AS order_count
FROM {{ ref('fact_order') }} f
JOIN {{ ref('dim_date') }} d ON d.date_id = f.date_id
GROUP BY 1
