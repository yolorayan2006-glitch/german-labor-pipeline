
INSERT INTO analytics.dim_metric (unit, source_tag, freq)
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
) AS items
ON CONFLICT (unit, source_tag, freq) DO NOTHING;