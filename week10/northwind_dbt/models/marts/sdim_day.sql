SELECT DISTINCT
    EXTRACT(ISODOW FROM order_date)::INT AS day_id,
    EXTRACT(ISODOW FROM order_date)::INT AS day,
    TO_CHAR(order_date, 'FMDay') AS day_of_week
FROM {{ ref('stg_orders') }}
