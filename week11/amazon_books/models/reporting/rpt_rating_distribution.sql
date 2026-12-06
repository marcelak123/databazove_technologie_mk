SELECT rating, COUNT(*) AS rating_count
FROM {{ ref('fact_rating') }}
GROUP BY rating
