{{ config(materialized='table') }}

SELECT
    ROW_NUMBER() OVER (ORDER BY unit, source_tag, freq) AS metric_id,
    unit,
    source_tag,
    freq
FROM (
    SELECT DISTINCT unit, source_tag, freq
    FROM (
        SELECT unit::text, source_tag::text, freq::text
        FROM public.income_raw
        WHERE unit IS NOT NULL AND source_tag IS NOT NULL AND freq IS NOT NULL
        UNION
        SELECT unit::text, source_tag::text, freq::text
        FROM public.employment_raw
        WHERE unit IS NOT NULL AND source_tag IS NOT NULL AND freq IS NOT NULL
        UNION
        SELECT unit::text, source_tag::text, freq::text
        FROM public.unemployment_raw
        WHERE unit IS NOT NULL AND source_tag IS NOT NULL AND freq IS NOT NULL
    ) AS metrics
) AS dedup_metrics