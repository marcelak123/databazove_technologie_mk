SELECT DISTINCT
    TO_CHAR(o.order_date, 'YYYYMMDD')::INT AS date_id,
    o.order_date,
    d.day_id AS day_id,
    EXTRACT(DAY FROM o.order_date)::INT AS day_of_month,
    EXTRACT(WEEK FROM o.order_date)::INT AS week,
    m.month_id,
    EXTRACT(YEAR FROM o.order_date)::INT AS year,
    q.quarter_id
FROM {{ ref('stg_orders') }} o
JOIN {{ ref('sdim_day') }} d ON d.day_id = EXTRACT(ISODOW FROM o.order_date)
JOIN {{ ref('sdim_month') }} m ON m.month_id = EXTRACT(MONTH FROM o.order_date)
JOIN {{ ref('sdim_quarter') }} q ON q.quarter_id = EXTRACT(QUARTER FROM o.order_date)
