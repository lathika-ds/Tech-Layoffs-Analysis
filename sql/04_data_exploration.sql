USE layoffs;

-- View all columns
SELECT *
FROM layoffs_staging;

-- View first 10 records
SELECT *
FROM layoffs_staging
LIMIT 10;

-- Total number of records
SELECT COUNT(*) AS total_records
FROM layoffs_staging;

-- Number of columns
SELECT COUNT(*) AS total_columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'layoffs'
AND TABLE_NAME = 'layoffs_staging';

-- Unique companies
SELECT COUNT(DISTINCT company) AS unique_companies
FROM layoffs_staging;

-- Unique industries
SELECT DISTINCT industry
FROM layoffs_staging;

-- Unique countries
SELECT DISTINCT country
FROM layoffs_staging;

-- Unique stages
SELECT DISTINCT stage
FROM layoffs_staging;

-- Date range
SELECT
    MIN(`date`) AS first_layoff_date,
    MAX(`date`) AS last_layoff_date
FROM layoffs_staging;