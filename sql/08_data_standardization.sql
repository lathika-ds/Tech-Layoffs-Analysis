USE layoffs;

-- Remove unnecessary spaces
UPDATE layoffs_cleaned
SET
    company = TRIM(company),
    location = TRIM(location),
    industry = TRIM(industry),
    stage = TRIM(stage),
    country = TRIM(country);

-- Remove trailing full stops from country names
UPDATE layoffs_cleaned
SET country = TRIM(TRAILING '.' FROM country)
WHERE country IS NOT NULL;

-- Check unique industries
SELECT DISTINCT industry
FROM layoffs_cleaned
ORDER BY industry;

-- Check unique countries
SELECT DISTINCT country
FROM layoffs_cleaned
ORDER BY country;

-- Check unique company names
SELECT DISTINCT company
FROM layoffs_cleaned
ORDER BY company;

-- Check unique stages
SELECT DISTINCT stage
FROM layoffs_cleaned
ORDER BY stage;