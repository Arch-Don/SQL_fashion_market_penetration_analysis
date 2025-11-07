-- Drive through into Apparels and Accessories with
--single product variant to better know your
--competitor
WITH wears_variant_count AS(SELECT
    "gender",
    "subCategory",
    COUNT("subCategory") AS num_of_variants
FROM styles
GROUP BY "gender","subCategory")

SELECT 
    wvc.*,
    s."productDisplayName",
    s."articleType",
    s."baseColour"
FROM wears_variant_count AS wvc
INNER JOIN styles AS s 
ON wvc."gender" = s."gender" 
AND wvc."subCategory" = s."subCategory" 
WHERE num_of_variants = 1;

SELECT *
FROM styles