SELECT u.user_id, u.first_name, u.last_name, u.age, u.gender,
    CASE WHEN u.age < 30 THEN '18–29'
         WHEN u.age < 50 THEN '30–49'
         WHEN u.age < 60 THEN '51–59'
         WHEN u.age < 70 THEN '60–69'
         ELSE '70+' END AS age_group,
    o.occupation_name AS occupation, e.education_name AS education
FROM {{ ref('stg_users') }} u
JOIN {{ ref('stg_occupations') }} o ON o.occupation_id = u.occupation_id
JOIN {{ ref('stg_education_levels') }} e ON e.education_id = u.education_id
