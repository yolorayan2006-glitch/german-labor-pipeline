{{ config(materialized='table') }}

SELECT
    ROW_NUMBER() OVER (ORDER BY na_item, direct) AS item_id,
    na_item,
    direct
FROM (
    SELECT DISTINCT na_item, direct
    FROM public.income_raw
    WHERE na_item IS NOT NULL AND direct IS NOT NULL
) AS items
