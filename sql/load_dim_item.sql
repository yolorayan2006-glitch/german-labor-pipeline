INSERT INTO analytics.dim_item (na_item, direct)
SELECT DISTINCT na_item, direct FROM (
SELECT na_item,direct
 FROM public.income_raw
  WHERE na_item IS NOT NULL AND direct IS NOT NULL ) AS items
ON CONFLICT (na_item,direct) DO NOTHING;

