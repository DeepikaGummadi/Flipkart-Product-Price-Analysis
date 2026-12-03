CREATE DATABASE flipkart_analysis;

USE flipkart_analysis;
USE flipkart_analysis;

CREATE TABLE IF NOT EXISTS products (
    product_id VARCHAR(100) PRIMARY KEY,
    product_name VARCHAR(500),
    brand VARCHAR(150),
    category VARCHAR(150),
    original_price DECIMAL(12,2),
    selling_price DECIMAL(12,2),
    rating DECIMAL(3,2),
    discount_amount DECIMAL(12,2),
    discount_percentage DECIMAL(6,2)
);

SHOW TABLES;
SELECT *
FROM cleaned_flipkart_products
LIMIT 10;
USE flipkart_analysis;

SELECT COUNT(*) AS total_records
FROM cleaned_flipkart_products;
DESCRIBE cleaned_flipkart_products;
SELECT *
FROM cleaned_flipkart_products
WHERE product_name IS NULL
   OR selling_price IS NULL
   OR brand IS NULL
   OR TRIM(product_name) = ''
   OR TRIM(brand) = '';
   SELECT product_id,
       COUNT(*) AS duplicate_count
FROM cleaned_flipkart_products
GROUP BY product_id
HAVING COUNT(*) > 1;
SELECT *
FROM cleaned_flipkart_products
WHERE retail_price <= 0
   OR selling_price < 0
   OR selling_price > retail_price;
   SELECT DISTINCT rating
FROM cleaned_flipkart_products
ORDER BY rating;
SELECT product_id,
       product_name,
       rating
FROM cleaned_flipkart_products
WHERE TRIM(rating) REGEXP '^[0-9]+([.][0-9]+)?$'
  AND CAST(rating AS DECIMAL(10,4))
      NOT BETWEEN 0 AND 5;
      SELECT product_name,
       retail_price,
       selling_price,
       discount_amount,
       ROUND(retail_price - selling_price, 2)
           AS calculated_discount
FROM cleaned_flipkart_products
WHERE ABS(
    discount_amount - (retail_price - selling_price)
) > 0.01;
SELECT category,
       COUNT(*) AS total_products
FROM cleaned_flipkart_products
GROUP BY category
ORDER BY total_products DESC;
SELECT category,
       ROUND(AVG(selling_price), 2) AS avg_price
FROM cleaned_flipkart_products
GROUP BY category
ORDER BY avg_price DESC;
SELECT brand,
       COUNT(*) AS total_products,
       ROUND(AVG(discount_percentage), 2)
           AS avg_discount
FROM cleaned_flipkart_products
WHERE brand IS NOT NULL
  AND TRIM(brand) <> ''
GROUP BY brand
ORDER BY avg_discount DESC
LIMIT 10;
SELECT product_name,
       brand,
       selling_price,
       CAST(rating AS DECIMAL(3,2))
           AS customer_rating
FROM cleaned_flipkart_products
WHERE TRIM(rating) REGEXP '^[0-9]+([.][0-9]+)?$'
  AND CAST(rating AS DECIMAL(10,4))
      BETWEEN 0 AND 5
ORDER BY customer_rating DESC,
         selling_price ASC
LIMIT 10;
SELECT product_name,
       brand,
       retail_price,
       selling_price,
       discount_percentage
FROM cleaned_flipkart_products
WHERE discount_percentage > 50
ORDER BY discount_percentage DESC;
SELECT product_name,
       brand,
       selling_price,
       CAST(rating AS DECIMAL(3,2))
           AS customer_rating,
       discount_percentage
FROM cleaned_flipkart_products
WHERE TRIM(rating) REGEXP '^[0-9]+([.][0-9]+)?$'
  AND CAST(rating AS DECIMAL(10,4))
      BETWEEN 4 AND 5
  AND discount_percentage >= 30
ORDER BY customer_rating DESC,
         discount_percentage DESC;
         SELECT price_segment,
       COUNT(*) AS total_products,
       COUNT(
           CASE
               WHEN TRIM(rating)
                    REGEXP '^[0-9]+([.][0-9]+)?$'
               THEN CASE
                   WHEN CAST(rating AS DECIMAL(10,4))
                        BETWEEN 0 AND 5
                   THEN 1
               END
           END
       ) AS rated_products,
       ROUND(
           AVG(
               CASE
                   WHEN TRIM(rating)
                        REGEXP '^[0-9]+([.][0-9]+)?$'
                   THEN CASE
                       WHEN CAST(rating AS DECIMAL(10,4))
                            BETWEEN 0 AND 5
                       THEN CAST(rating AS DECIMAL(3,2))
                   END
               END
           ), 2
       ) AS avg_rating
FROM cleaned_flipkart_products
GROUP BY price_segment
ORDER BY avg_rating DESC;
SELECT
    COUNT(*) AS total_products,
    COUNT(DISTINCT NULLIF(TRIM(brand), ''))
        AS total_brands,
    COUNT(DISTINCT category) AS total_categories,
    ROUND(AVG(retail_price), 2)
        AS avg_retail_price,
    ROUND(AVG(selling_price), 2)
        AS avg_selling_price,
    ROUND(AVG(discount_percentage), 2)
        AS avg_discount_percentage,
    ROUND(AVG(discount_amount), 2)
        AS avg_savings
FROM cleaned_flipkart_products;
      SELECT brand,
       COUNT(*) AS total_products
FROM cleaned_flipkart_products
WHERE brand IS NOT NULL
  AND TRIM(brand) <> ''
GROUP BY brand
ORDER BY total_products DESC
LIMIT 10;
SELECT category,
       ROUND(AVG(retail_price), 2)
           AS avg_retail_price,
       ROUND(AVG(selling_price), 2)
           AS avg_selling_price,
       ROUND(AVG(discount_amount), 2)
           AS avg_savings
FROM cleaned_flipkart_products
GROUP BY category
ORDER BY avg_savings DESC;
SELECT discount_category,
       COUNT(*) AS total_products,
       ROUND(AVG(discount_percentage), 2)
           AS avg_discount
FROM cleaned_flipkart_products
GROUP BY discount_category
ORDER BY total_products DESC;
SELECT price_segment,
       COUNT(*) AS total_products,
       ROUND(AVG(selling_price), 2)
           AS avg_price,
       ROUND(AVG(discount_percentage), 2)
           AS avg_discount
FROM cleaned_flipkart_products
GROUP BY price_segment
ORDER BY avg_price DESC;
SELECT rating_category,
       COUNT(*) AS total_products
FROM cleaned_flipkart_products
GROUP BY rating_category
ORDER BY total_products DESC;
SELECT product_name,
       brand,
       category,
       retail_price,
       selling_price,
       discount_percentage
FROM cleaned_flipkart_products
WHERE selling_price IS NOT NULL
ORDER BY selling_price DESC
LIMIT 10;
CREATE OR REPLACE VIEW vw_product_analysis AS

SELECT
    product_id,
    product_name,
    category,
    brand,
    retail_price AS original_price,
    selling_price,

    CASE
        WHEN TRIM(rating)
             REGEXP '^[0-9]+([.][0-9]+)?$'
        THEN CASE
            WHEN CAST(rating AS DECIMAL(10,4))
                 BETWEEN 0 AND 5
            THEN CAST(rating AS DECIMAL(3,2))
        END
        ELSE NULL
    END AS rating,

    CASE
        WHEN TRIM(overall_rating)
             REGEXP '^[0-9]+([.][0-9]+)?$'
        THEN CASE
            WHEN CAST(overall_rating AS DECIMAL(10,4))
                 BETWEEN 0 AND 5
            THEN CAST(overall_rating AS DECIMAL(3,2))
        END
        ELSE NULL
    END AS overall_rating,

    discount_amount,
    discount_percentage,
    price_segment,
    discount_category,
    rating_category

FROM cleaned_flipkart_products;
SELECT
    COUNT(*) AS total_products,
    COUNT(DISTINCT NULLIF(TRIM(brand), ''))
        AS total_brands,
    COUNT(DISTINCT category) AS total_categories,
    ROUND(AVG(original_price), 2)
        AS avg_original_price,
    ROUND(AVG(selling_price), 2)
        AS avg_selling_price,
    ROUND(AVG(discount_percentage), 2)
        AS avg_discount,
    ROUND(AVG(rating), 2)
        AS avg_rating,
    COUNT(rating) AS rated_products
FROM vw_product_analysis;