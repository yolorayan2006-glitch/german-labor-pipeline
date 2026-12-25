{{ config(materialized='table') }}

SELECT
    d.demo_id,
    t.time_id,
    g.geo_id,
    m.metric_id,
    r."OBS_VALUE" AS obs_value,
    r."OBS_FLAG" AS obs_flag,
    r."CONF_STATUS" AS conf_status
FROM {{ source('raw_data', 'unemployment_raw') }} r
JOIN {{ ref('dim_demo') }} d
    ON d.sex = r.sex AND d.age = r.age
JOIN {{ ref('dim_time') }} t
    ON t.time_period = r."TIME_PERIOD"::text
JOIN {{ ref('dim_geo') }} g
    ON g.geo = r.geo
JOIN {{ ref('dim_metric') }} m
    ON m.unit = r.unit
    AND m.freq = r.freq
    AND m.source_tag = r.source_tag
WHERE r."OBS_VALUE" IS NOT NULL