-- 1. Which item codes are duplicated, and how many times
SELECT
    UPPER(TRIM(item_code)) AS clean_item_code,
    COUNT(*) AS occurrences
FROM products
WHERE TRIM(item_code) <> ''
GROUP BY UPPER(TRIM(item_code))
HAVING COUNT(*) > 1
ORDER BY occurrences DESC, clean_item_code;

-- 2. Full rows for those duplicates, to compare them side by side
SELECT p.*
FROM products AS p
JOIN (
    SELECT UPPER(TRIM(item_code)) AS clean_item_code
    FROM products
    WHERE TRIM(item_code) <> ''
    GROUP BY UPPER(TRIM(item_code))
    HAVING COUNT(*) > 1
) AS d
    ON UPPER(TRIM(p.item_code)) = d.clean_item_code
ORDER BY d.clean_item_code, p.item_name;
