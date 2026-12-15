INSERT INTO analytics.dim_demo (sex, age)
SELECT DISTINCT sex, age FROM (
    SELECT sex, age
    FROM public.employment_raw
    WHERE sex IS NOT NULL AND age IS NOT NULL
    UNION
    SELECT sex, age
    FROM public.unemployment_raw
    WHERE sex IS NOT NULL AND age IS NOT NULL
) AS demos
ON CONFLICT (sex, age) DO NOTHING;