INSERT INTO analytics.dim_time (time_period) 
SELECT time_period FROM public.unemployment_raw WHERE time_period IS NOT NULL
UNION
SELECT time_period FROM public.income_raw WHERE time_period IS NOT NULL
UNION
SELECT time_period FROM public.employment_raw WHERE time_period IS NOT NULL
ON CONFLICT (time_period) DO NOTHING;