CREATE VIEW duplicate_items AS
SELECT
    r.category,
    d.clean_item_code,
    r.description,
    r.hazard_id,
    r.reagent_subset,
    r.storage_condition,
    r.lot_mgt,
    r.serial_mgt
FROM duplicate_item_code AS d
LEFT JOIN renaissance_stockfile AS r
    ON d.clean_item_code = UPPER(TRIM(r.item_code));
