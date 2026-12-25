USE layoffs;

LOAD DATA LOCAL INFILE
'C:/Users/Lathika/Documents/SQL-projects/Tech-Layoffs-Analysis/data/layoffs.csv'

INTO TABLE layoffs_staging

FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'

LINES TERMINATED BY '\r\n'

IGNORE 1 LINES

(@company, @location, @industry, @total_laid_off,
 @date, @funds_raised, @stage, @country, @percentage_laid_off)

SET
company = NULLIF(TRIM(@company), ''),
location = NULLIF(TRIM(@location), ''),
industry = NULLIF(TRIM(@industry), ''),
total_laid_off = NULLIF(TRIM(@total_laid_off), ''),
`date` = STR_TO_DATE(NULLIF(TRIM(@date), ''), '%c/%e/%Y'),
funds_raised = NULLIF(TRIM(@funds_raised), ''),
stage = NULLIF(TRIM(@stage), ''),
country = NULLIF(TRIM(@country), ''),
percentage_laid_off = NULLIF(TRIM(@percentage_laid_off), '');

-- Verify imported records
SELECT COUNT(*) AS total_records
FROM layoffs_staging;