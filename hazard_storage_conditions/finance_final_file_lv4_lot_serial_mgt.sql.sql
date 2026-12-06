-- CREATE VIEW finance_final_file_lv4 AS
SELECT 
			category,
			item_code,
			description,
			hazard_id,
			reagent_subset,
			storage_condition,
			CASE
				WHEN item_code IN ('7C1401','7C1503','300287','CY015-C07','CY015-C06','CY015-C09','CY015-C05','528100','111801','130148','X0003','X0004','6P1401','1R3801','111905') THEN 'Yes'
				WHEN reagent_subset = 'Not reagent' THEN 'No'
                ELSE 'Yes'
                
                END AS lot_mgt,
			CASE
				WHEN category = 'Analyser' THEN 'Yes'
                ELSE 'No'
                END AS serial_mgt
			

FROM finance_final_lv3
-- WHERE lot_mgt = 'NO'
-- WHERE reagent_subset = 'NOT REAGENT'
-- WHERE serial_mgt = 'Yes';
