SELECT DISTINCT
    TO_CHAR(rated_at, 'YYYYMMDD')::INT AS date_id,
    rated_at::DATE AS rating_date,
     EXTRACT(YEAR FROM rated_at)::INT AS year,
    EXTRACT(MONTH FROM rated_at)::INT AS month,
    EXTRACT(DAY FROM rated_at)::INT AS day,
    EXTRACT(ISODOW FROM rated_at)::INT AS day_of_week
FROM {{ ref('stg_ratings') }}
