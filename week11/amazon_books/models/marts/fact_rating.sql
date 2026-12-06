{{ config(indexes=[
    {'columns': ['rating_id'], 'unique': true},
    {'columns': ['user_id']}, {'columns': ['isbn']},
    {'columns': ['date_id']}
]) }}
SELECT r.rating_id, u.user_id, b.isbn,
    d.date_id, r.rated_at, r.rating
FROM {{ ref('stg_ratings') }} r
JOIN {{ ref('dim_user') }} u ON u.user_id = r.user_id
JOIN {{ ref('dim_book') }} b ON b.isbn = r.isbn
JOIN {{ ref('dim_date') }} d ON d.rating_date = r.rated_at::DATE
