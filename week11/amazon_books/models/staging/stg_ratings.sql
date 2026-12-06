SELECT rating_id,
    NULLIF(TRIM(userid), '')::INT AS user_id,
    NULLIF(TRIM(isbn), '') AS isbn,
    NULLIF(TRIM(rating), '')::NUMERIC(5,2) AS rating,
    NULLIF(TRIM(datetime), '')::TIMESTAMP AS rated_at
FROM {{ source('bronze', 'ratings') }}
