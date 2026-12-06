CREATE SCHEMA IF NOT EXISTS analytics;

CREATE TABLE IF NOT EXISTS analytics.fact_employment
(
    fact_employment_id SERIAL primary key,
    demo_id INT NOT NULL REFERENCES analytics.dim_demo(demo_id),
time_id INT NOT NULL REFERENCES analytics.dim_time(time_id),
geo_id INT NOT NULL REFERENCES analytics.dim_geo(geo_id),
metric_id INT NOT NULL REFERENCES analytics.dim_metric(metric_id),
OBS_VALUE NUMERIC(18,4),
OBS_FLAG VARCHAR(20),
CONF_STATUS VARCHAR(20)


);

CREATE TABLE IF NOT EXISTS analytics.fact_unemployment
(
    fact_unemployment_id SERIAL primary key,

demo_id INT NOT NULL REFERENCES analytics.dim_demo(demo_id),
time_id INT NOT NULL REFERENCES analytics.dim_time(time_id),
geo_id INT NOT NULL REFERENCES analytics.dim_geo(geo_id),
metric_id INT NOT NULL REFERENCES analytics.dim_metric(metric_id),
OBS_VALUE NUMERIC(18,4),
OBS_FLAG VARCHAR(20),
CONF_STATUS VARCHAR(20)

);

CREATE TABLE IF NOT EXISTS analytics.fact_income
(
    fact_income_id SERIAL primary key,
    item_id INT NOT NULL REFERENCES analytics.dim_item(item_id),
time_id INT NOT NULL REFERENCES analytics.dim_time(time_id),
geo_id INT NOT NULL REFERENCES analytics.dim_geo(geo_id),
metric_id INT NOT NULL REFERENCES analytics.dim_metric(metric_id),
OBS_VALUE NUMERIC(18,4),
OBS_FLAG VARCHAR(20),
CONF_STATUS VARCHAR(20)

);
