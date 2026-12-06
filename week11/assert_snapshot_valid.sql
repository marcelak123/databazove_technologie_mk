SELECT
    user_id,
    dbt_scd_id,
    dbt_valid_from,
    dbt_valid_to
FROM {{ ref('snap_users') }}
WHERE dbt_valid_to < dbt_valid_from

--dbt test --select assert_snapshot_valid
--dbt docs generate
--dbt docs serve