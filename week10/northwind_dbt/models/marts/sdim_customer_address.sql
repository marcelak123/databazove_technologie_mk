SELECT customer_id AS address_id, address
FROM {{ ref('stg_customers') }}
