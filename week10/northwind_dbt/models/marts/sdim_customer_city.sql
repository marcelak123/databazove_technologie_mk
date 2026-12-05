SELECT customer_id AS city_id, city
FROM {{ ref('stg_customers') }}
