SELECT NULLIF(TRIM(occupationid), '')::INT AS occupation_id,
    NULLIF(TRIM(name), '') AS occupation_name
FROM {{ source('bronze', 'occupations') }}
