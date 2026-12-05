{{ config(indexes=[
    {'columns': ['order_id']}, {'columns': ['date_id']},
    {'columns': ['product_id']}, {'columns': ['customer_id']},
    {'columns': ['employee_id']}, {'columns': ['shipper_id']}
]) }}
SELECT od.order_detail_id, o.order_id, od.quantity,
    p.price, od.quantity * p.price AS revenue,
    d.date_id, e.employee_id, s.shipper_id,
    m.product_id, c.customer_id
FROM {{ ref('stg_orderdetails') }} od
JOIN {{ ref('stg_orders') }} o ON o.order_id = od.order_id
JOIN {{ ref('stg_products') }} p ON p.product_id = od.product_id
JOIN {{ ref('dim_date') }} d ON d.order_date = o.order_date
JOIN {{ ref('dim_employee') }} e ON e.employee_id = o.employee_id
JOIN {{ ref('dim_shipper') }} s ON s.shipper_id = o.shipper_id
JOIN {{ ref('dim_product') }} m ON m.product_id = od.product_id
JOIN {{ ref('dim_customer') }} c ON c.customer_id = o.customer_id
