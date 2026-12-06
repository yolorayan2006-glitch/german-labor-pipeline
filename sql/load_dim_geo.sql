INSERT INTO analytics.dim_geo (geo) 
SELECT geo FROM public.employment_raw WHERE geo IS NOT NULL
UNION
SELECT geo FROM public.unemployment_raw WHERE geo IS NOT NULL
UNION
SELECT geo FROM public.income_raw WHERE geo IS NOT NULL
ON CONFLICT (geo) DO NOTHING;
