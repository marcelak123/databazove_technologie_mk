SELECT employee_id, last_name, first_name FROM {{ ref('stg_employees') }}
