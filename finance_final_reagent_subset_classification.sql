SELECT
    category,
    item_code,
    description,
    CASE
        WHEN category IS NULL OR category NOT LIKE '%reagent%'  --to only check reagent category first
            THEN 'Not reagent'
        WHEN description REGEXP 'calib|(^|[^a-z])cal(s?([^a-z]|$)|set)'
            THEN 'Calibrator'
        WHEN description REGEXP 'control|ctrl|(^|[^a-z])(ctl|cont([^a-z]|$))'
            THEN 'Control'
        WHEN description REGEXP 'emrld|wash|m-chem|multichem|[0-9] ?(''?t([^a-z0-9]|$)|(''s )?tests?)'
            THEN 'Kit'
        ELSE 'Unclassified'
    END AS reagent_subset
FROM finance_final;
