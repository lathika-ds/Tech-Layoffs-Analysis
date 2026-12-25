
USE layoffs;

-- 1. Identify exact duplicate records

WITH duplicate_check AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY
                company,
                location,
                industry,
                total_laid_off,
                `date`,
                funds_raised,
                stage,
                country,
                percentage_laid_off
            ORDER BY company
        ) AS row_num
    FROM layoffs_staging
)
SELECT *
FROM duplicate_check
WHERE row_num > 1;


-- 2. Count the exact duplicate records

WITH duplicate_check AS (
    SELECT
        ROW_NUMBER() OVER (
            PARTITION BY
                company,
                location,
                industry,
                total_laid_off,
                `date`,
                funds_raised,
                stage,
                country,
                percentage_laid_off
            ORDER BY company
        ) AS row_num
    FROM layoffs_staging
)
SELECT COUNT(*) AS duplicate_count
FROM duplicate_check
WHERE row_num > 1;


-- 3. Count total records in staging table

SELECT COUNT(*) AS total_records
FROM layoffs_staging;
