
USE layoffs;

-- ==========================================
-- 1. Count NULL values in each column
-- ==========================================

SELECT
    COUNT(*) AS total_rows,
    SUM(company IS NULL) AS company_nulls,
    SUM(location IS NULL) AS location_nulls,
    SUM(industry IS NULL) AS industry_nulls,
    SUM(total_laid_off IS NULL) AS total_laid_off_nulls,
    SUM(`date` IS NULL) AS date_nulls,
    SUM(funds_raised IS NULL) AS funds_raised_nulls,
    SUM(stage IS NULL) AS stage_nulls,
    SUM(country IS NULL) AS country_nulls,
    SUM(percentage_laid_off IS NULL) AS percentage_nulls
FROM layoffs_staging;


-- ==========================================
-- 2. Find rows where total_laid_off is NULL
-- ==========================================

SELECT *
FROM layoffs_staging
WHERE total_laid_off IS NULL;


-- ==========================================
-- 3. Find rows where percentage_laid_off is NULL
-- ==========================================

SELECT *
FROM layoffs_staging
WHERE percentage_laid_off IS NULL;


-- ==========================================
-- 4. Find rows where both values are NULL
-- ==========================================

SELECT *
FROM layoffs_staging
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;


-- ==========================================
-- 5. Count rows where both values are NULL
-- ==========================================

SELECT COUNT(*) AS both_columns_missing
FROM layoffs_staging
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;


-- ==========================================
-- 6. Display missing values vertically
-- ==========================================

SELECT 'company' AS column_name, COUNT(*) AS missing_values
FROM layoffs_staging
WHERE company IS NULL

UNION ALL

SELECT 'location', COUNT(*)
FROM layoffs_staging
WHERE location IS NULL

UNION ALL

SELECT 'industry', COUNT(*)
FROM layoffs_staging
WHERE industry IS NULL

UNION ALL

SELECT 'total_laid_off', COUNT(*)
FROM layoffs_staging
WHERE total_laid_off IS NULL

UNION ALL

SELECT 'date', COUNT(*)
FROM layoffs_staging
WHERE `date` IS NULL

UNION ALL

SELECT 'funds_raised', COUNT(*)
FROM layoffs_staging
WHERE funds_raised IS NULL

UNION ALL

SELECT 'stage', COUNT(*)
FROM layoffs_staging
WHERE stage IS NULL

UNION ALL

SELECT 'country', COUNT(*)
FROM layoffs_staging
WHERE country IS NULL

UNION ALL

SELECT 'percentage_laid_off', COUNT(*)
FROM layoffs_staging
WHERE percentage_laid_off IS NULL;
