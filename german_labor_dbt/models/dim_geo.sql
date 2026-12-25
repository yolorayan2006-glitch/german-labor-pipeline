{{ config(materialized='table') }}

SELECT
    ROW_NUMBER() OVER (ORDER BY geo) AS geo_id,
    geo
FROM (
    SELECT geo FROM public.employment_raw WHERE geo IS NOT NULL
    UNION
    SELECT geo FROM public.unemployment_raw WHERE geo IS NOT NULL
    UNION
    SELECT geo FROM public.income_raw WHERE geo IS NOT NULL
) AS geos