-- TOP 20 Apparel and Accessories with most product variety
--Hence Involves greater market competition
SELECT
    "gender",
    "subCategory",
    COUNT("subCategory") AS num_of_product_variants
FROM styles
GROUP BY "gender","subCategory"
ORDER BY COUNT("subCategory") DESC
LIMIT 20;

-- TOP 20 Apparel and Accessories with least product variety
--Hence Involves lesser market competition
SELECT
    "gender",
    "subCategory",
    COUNT("subCategory") AS num_of_product_variants
FROM styles
GROUP BY "gender","subCategory"
ORDER BY COUNT("subCategory")
LIMIT 20