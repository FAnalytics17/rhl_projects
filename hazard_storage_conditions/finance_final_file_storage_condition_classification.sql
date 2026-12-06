-- CREATE VIEW storage_cdn_lv6 AS
-- classification final kits, cals and ctls AS


SELECT 
			category,
			item_code,
			description,
			hazard_id,
			reagent_subset,
			CASE 
				WHEN storage_condition IS NOT NULL THEN storage_condition
                WHEN reagent_subset = 'Not reagent' THEN 'Ambient'
                WHEN description REGEXP 'multichem'
					OR item_code IN ('2P1301','8P1301','8K2501','1P7401','8D1502','3P2502','1R1801','6P2201','7K7601','2K4701','7P6601','8P9010','8P8811') THEN 'Freezer'
				WHEN item_code IN('1E4604','8P6901','8P7001') THEN 'Ambient'
                WHEN reagent_subset LIKE 'calibrator' THEN 'Cold room'
                WHEN reagent_subset LIKE 'control'
					AND item_code IN('8P3111','2R1011','4S7911','8P1310','8K2513','3P2511','1R1810','6P2210','9P3510') THEN 'Freezer'
				WHEN reagent_subset LIKE 'control' THEN 'Cold room'
                WHEN item_code IN ('7P5320','1R6070','IHP602','935','3H4001','6C5458','9D3920','9H6201','8H5201','1H7301','6P1368','2R5250','8P7640','332604-201','L-5240','CY015-WS','ET00052500','41FK10','05FK60',
									'332525','319102','1P0603','1L7555','4S9120','4T7302','4U3020','4T3420','7D2741','9P3940','7P5720','9H4802','9H4702','9H4602','1R5950','6P1270','3R3025','9H6003','6E2368',
                                    '6C5563','7P5920','7D7932','7D8250','1E4921','2P3211') THEN 'Ambient'
                WHEN reagent_subset = 'Kit' THEN 'Cold room'
                
                
			
            ELSE 'unclassified'
            END AS storage_condition



FROM finance_final_lv2
-- WHERE reagent_subset LIKE 'Kit'
-- WHERE reagent_subset LIKE 'control' OR reagent_subset LIKE 'CALIBRATOR'
-- WHERE item_code LIKE '%L-5240%'
-- WHERE description LIKE '%multichem%'
-- WHERE category LIKE '%REAGENT%';
-- WHERE storage_condition LIKE 'UNCLASSIFIED';
