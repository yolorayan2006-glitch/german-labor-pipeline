{{ config(materialized='table') }}

SELECT
    ROW_NUMBER() OVER (ORDER BY time_period) AS time_id,
    time_period
FROM (
    SELECT "TIME_PERIOD"::text AS time_period FROM public.unemployment_raw WHERE "TIME_PERIOD" IS NOT NULL
    UNION
    SELECT "TIME_PERIOD"::text AS time_period FROM public.income_raw WHERE "TIME_PERIOD" IS NOT NULL
    UNION
    SELECT "TIME_PERIOD"::text AS time_period FROM public.employment_raw WHERE "TIME_PERIOD" IS NOT NULL
) AS times