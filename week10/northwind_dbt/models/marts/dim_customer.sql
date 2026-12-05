SELECT c.customer_id, c.customer_name,
    a.address_id, ci.city_id, co.country_id
FROM {{ ref('stg_customers') }} c
JOIN {{ ref('sdim_customer_address') }} a ON a.address_id = c.customer_id
JOIN {{ ref('sdim_customer_city') }} ci ON ci.city_id = c.customer_id
JOIN {{ ref('sdim_customer_country') }} co ON co.country_id = c.customer_id
