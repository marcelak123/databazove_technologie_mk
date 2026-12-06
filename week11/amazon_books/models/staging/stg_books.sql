SELECT DISTINCT
    NULLIF(TRIM(isbn), '') AS isbn,
    NULLIF(TRIM(title), '') AS title,
    NULLIF(TRIM(author), '') AS author,
    CASE WHEN TRIM(year) ~ '^[0-9]{1,4}$' THEN
        CASE WHEN TRIM(year)::INT BETWEEN 1 AND EXTRACT(YEAR FROM CURRENT_DATE)::INT
             THEN TRIM(year)::INT END
    END AS release_year,
FROM {{ source('bronze', 'books') }}
