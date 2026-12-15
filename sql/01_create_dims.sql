
CREATE SCHEMA IF NOT EXISTS analytics;

CREATE TABLE IF NOT EXISTS analytics.dim_metric
(
    metric_id SERIAL PRIMARY KEY,
    unit VARCHAR(20) NOT NULL,
    freq VARCHAR(30) NOT NULL,
    source_tag VARCHAR(100) NOT NULL,
    UNIQUE (unit, freq, source_tag)
);

CREATE TABLE IF NOT EXISTS analytics.dim_demo
(
    demo_id SERIAL PRIMARY KEY,
    sex VARCHAR(20) NOT NULL,
    age VARCHAR(20) NOT NULL,
    UNIQUE (sex, age)
);

CREATE TABLE IF NOT EXISTS analytics.dim_item
(
    item_id SERIAL PRIMARY KEY,
    na_item VARCHAR(30) NOT NULL,
    direct VARCHAR(30) NOT NULL,
    UNIQUE (na_item, direct)
);


CREATE TABLE IF NOT EXISTS analytics.dim_time
(
    time_id SERIAL PRIMARY KEY,
    time_period VARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS analytics.dim_geo
(
    geo_id SERIAL PRIMARY KEY,
    geo VARCHAR(30) NOT NULL UNIQUE
);