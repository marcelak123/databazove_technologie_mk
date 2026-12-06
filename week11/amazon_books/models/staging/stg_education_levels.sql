SELECT NULLIF(TRIM(educationid), '')::INT AS education_id,
    NULLIF(TRIM(name), '') AS education_name
FROM {{ source('bronze', 'education_levels') }}
