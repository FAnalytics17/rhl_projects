SELECT 
			fr.*,
            sc.storage_condition AS storage_condition, 
            sc.hazard_id AS hazard_id

FROM finance_report AS fr

LEFT JOIN (
	SELECT UPPER(TRIM(item_code)) AS item_code,
    MAX(storage_condition) AS storage_condition,
    MAX(hazard_id) AS hazard_id
    
    FROM storage_and_category 
    
    GROUP BY UPPER(TRIM(item_code))
    ) AS sc
		
ON sc.item_code= UPPER(TRIM(fr.item_code))

;
