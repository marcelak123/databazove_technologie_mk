SELECT NULLIF(TRIM(userid), '')::INT AS user_id,
    NULLIF(TRIM(fname), '') AS first_name,
    NULLIF(TRIM(lname), '') AS last_name,
    NULLIF(TRIM(age), '')::INT AS age,
    INITCAP(TRIM(gender)) AS gender,
    NULLIF(TRIM(occupationid), '')::INT AS occupation_id,
    NULLIF(TRIM(educationid), '')::INT AS education_id
FROM {{ source('bronze', 'users') }}
