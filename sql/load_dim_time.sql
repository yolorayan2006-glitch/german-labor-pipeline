INSERT INTO analytics.dim_time (time_period)
SELECT "TIME_PERIOD"::text FROM public.unemployment_raw WHERE "TIME_PERIOD" IS NOT NULL
UNION
SELECT "TIME_PERIOD"::text FROM public.income_raw WHERE "TIME_PERIOD" IS NOT NULL
UNION
SELECT "TIME_PERIOD"::text FROM public.employment_raw WHERE "TIME_PERIOD" IS NOT NULL
ON CONFLICT (time_period) DO NOTHING;