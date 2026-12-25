{{ config(materialized='table') }}

SELECT
    ROW_NUMBER() OVER (ORDER BY sex, age) AS demo_id,
    sex,
    age
FROM (
    SELECT sex, age FROM public.employment_raw WHERE sex IS NOT NULL AND age IS NOT NULL
    UNION
    SELECT sex, age FROM public.unemployment_raw WHERE sex IS NOT NULL AND age IS NOT NULL
) AS demos