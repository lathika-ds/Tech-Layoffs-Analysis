USE layoffs;

-- Remove an earlier cleaned table if rerunning this script
DROP TABLE IF EXISTS layoffs_cleaned;

-- Create a cleaned table
CREATE TABLE layoffs_cleaned AS

SELECT
    company,
    location,
    industry,
    total_laid_off,
    `date`,
    funds_raised,
    stage,
    country,
    percentage_laid_off

FROM (
    SELECT
        NULLIF(TRIM(company), '') AS company,
        NULLIF(TRIM(location), '') AS location,
        NULLIF(TRIM(industry), '') AS industry,
        total_laid_off,
        `date`,
        funds_raised,
        NULLIF(TRIM(stage), '') AS stage,
        NULLIF(TRIM(country), '') AS country,
        percentage_laid_off,

        ROW_NUMBER() OVER (
            PARTITION BY
                NULLIF(TRIM(company), ''),
                NULLIF(TRIM(location), ''),
                NULLIF(TRIM(industry), ''),
                total_laid_off,
                `date`,
                funds_raised,
                NULLIF(TRIM(stage), ''),
                NULLIF(TRIM(country), ''),
                percentage_laid_off
            ORDER BY company
        ) AS row_num

    FROM layoffs_staging
) AS cleaned_data

WHERE row_num = 1;

-- Check the cleaned table
SELECT *
FROM layoffs_cleaned
LIMIT 10;

-- Check total cleaned records
SELECT COUNT(*) AS cleaned_records
FROM layoffs_cleaned;