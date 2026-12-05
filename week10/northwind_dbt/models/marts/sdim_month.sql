SELECT DISTINCT EXTRACT(MONTH FROM order_date)::INT AS month_id,
    EXTRACT(MONTH FROM order_date)::INT AS month,
    TO_CHAR(order_date, 'FMMonth') AS month_name
FROM {{ ref('stg_orders') }}
