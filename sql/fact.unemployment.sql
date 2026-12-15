INSERT INTO analytics.fact_unemployment (
    demo_id,
    time_id,
    geo_id,
    metric_id,
    obs_value,
    obs_flag,
    conf_status
)
SELECT
    d.demo_id,
    t.time_id,
    g.geo_id,
    m.metric_id,
    r."OBS_VALUE",
    r."OBS_FLAG",
    r."CONF_STATUS"
FROM public.unemployment_raw r
JOIN analytics.dim_demo d
    ON d.sex = r.sex AND d.age = r.age
JOIN analytics.dim_time t
    ON t.time_period = r."TIME_PERIOD"::text
JOIN analytics.dim_geo g
    ON g.geo = r.geo
JOIN analytics.dim_metric m
    ON m.unit = r.unit
   AND m.freq = r.freq
   AND m.source_tag = r.source_tag
WHERE r."OBS_VALUE" IS NOT NULL;