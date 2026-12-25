USE layoffs;

-- 1. Total number of records
SELECT COUNT(*) AS total_records
FROM layoffs_cleaned;

-- 2. Total layoffs
SELECT SUM(total_laid_off) AS total_layoffs
FROM layoffs_cleaned;

-- 3. Company with the highest layoffs
SELECT
    company,
    SUM(total_laid_off) AS total_layoffs
FROM layoffs_cleaned
GROUP BY company
ORDER BY total_layoffs DESC
LIMIT 10;

-- 4. Layoffs by industry
SELECT
    industry,
    SUM(total_laid_off) AS total_layoffs
FROM layoffs_cleaned
GROUP BY industry
ORDER BY total_layoffs DESC;

-- 5. Layoffs by country
SELECT
    country,
    SUM(total_laid_off) AS total_layoffs
FROM layoffs_cleaned
GROUP BY country
ORDER BY total_layoffs DESC;

-- 6. Layoffs by year
SELECT
    YEAR(`date`) AS year,
    SUM(total_laid_off) AS total_layoffs
FROM layoffs_cleaned
WHERE `date` IS NOT NULL
GROUP BY YEAR(`date`)
ORDER BY year;

-- 7. Layoffs by company stage
SELECT
    stage,
    SUM(total_laid_off) AS total_layoffs
FROM layoffs_cleaned
GROUP BY stage
ORDER BY total_layoffs DESC;

-- 8. Monthly layoffs
SELECT
    DATE_FORMAT(`date`, '%Y-%m') AS month,
    SUM(total_laid_off) AS total_layoffs
FROM layoffs_cleaned
WHERE `date` IS NOT NULL
GROUP BY DATE_FORMAT(`date`, '%Y-%m')
ORDER BY month;

-- 9. Companies with 100% layoffs
SELECT
    company,
    location,
    total_laid_off,
    percentage_laid_off
FROM layoffs_cleaned
WHERE percentage_laid_off = 1;

-- 10. Top 10 locations by layoffs
SELECT
    location,
    SUM(total_laid_off) AS total_layoffs
FROM layoffs_cleaned
GROUP BY location
ORDER BY total_layoffs DESC
LIMIT 10;

-- 11. Average percentage of layoffs by industry
SELECT
    industry,
    ROUND(AVG(percentage_laid_off) * 100, 2) AS average_layoff_percentage
FROM layoffs_cleaned
WHERE percentage_laid_off IS NOT NULL
GROUP BY industry
ORDER BY average_layoff_percentage DESC;

-- 12. Highest layoffs in a single day
SELECT
    `date`,
    SUM(total_laid_off) AS total_layoffs
FROM layoffs_cleaned
WHERE `date` IS NOT NULL
GROUP BY `date`
ORDER BY total_layoffs DESC
LIMIT 10;