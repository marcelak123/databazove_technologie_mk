SELECT supplier_id AS country_id, country
FROM {{ ref('stg_suppliers') }}
