CREATE SCHEMA IF NOT EXISTS analytics;
    CREATE TABLE IF NOT EXISTS analytics.dim_time
    (
    time_id SERIAL PRIMARY KEY,
    time_period VARCHAR (30) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS analytics.dim_geo
(
geo_id SERIAL PRIMARY KEY,
geo VARCHAR (30) NOT NULL UNIQUE
);

    CREATE TABLE IF NOT EXISTS analytics.dim_metric 
    (
    metric_id SERIAL PRIMARY KEY,
    unit VARCHAR (20),
    freq VARCHAR (30),
    source_tag VARCHAR (100)
);

    CREATE TABLE IF NOT EXISTS analytics.dim_demo
    (
    demo_id SERIAL PRIMARY KEY,
    sex VARCHAR (20),
    age VARCHAR (20)
    
);

CREATE TABLE IF NOT EXISTS analytics.dim_item
(
item_id SERIAL PRIMARY KEY,
na_item VARCHAR (30),
direct varchar(30)
);


