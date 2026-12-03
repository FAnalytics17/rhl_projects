SELECT 
			fr.category AS category,
           UPPER(TRIM(fr.item_code)) AS item_code,
            fr.description AS description,
            sc.storage_condition AS storage_condition, 
            sc.hazard_id AS hazard_id

FROM finance_report AS fr

LEFT JOIN storage_and_category AS sc
ON fr.item_code= UPPER(TRIM(sc.item_code))

;
