SELECT p.product_id, p.product_name, p.product_unit,
    s.supplier_name, c.category_id, a.address_id, ci.city_id, co.country_id
FROM {{ ref('stg_products') }} p
JOIN {{ ref('stg_suppliers') }} s ON s.supplier_id = p.supplier_id
JOIN {{ ref('sdim_category') }} c ON c.category_id = p.category_id
JOIN {{ ref('sdim_supplier_address') }} a ON a.address_id = s.supplier_id
JOIN {{ ref('sdim_supplier_city') }} ci ON ci.city_id = s.supplier_id
JOIN {{ ref('sdim_supplier_country') }} co ON co.country_id = s.supplier_id
