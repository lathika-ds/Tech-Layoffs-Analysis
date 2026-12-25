USE layoffs;

CREATE TABLE IF NOT EXISTS layoffs_staging (
    company VARCHAR(255),
    location VARCHAR(255),
    industry VARCHAR(255),
    total_laid_off INT,
    `date` DATE,
    funds_raised DECIMAL(15,2),
    stage VARCHAR(100),
    country VARCHAR(100),
    percentage_laid_off DECIMAL(5,2)
);

DESCRIBE layoffs_staging;