CREATE DATABASE world_layoffs;
USE world_layoffs;
SHOW TABLES;
SELECT *
FROM layoffs
LIMIT 5;
SELECT COUNT(*)
FROM layoffs;
CREATE TABLE layoffs_staging
LIKE layoffs;
INSERT INTO layoffs_staging
SELECT *
FROM layoffs;
SELECT COUNT(*) FROM layoffs_staging;
DROP TABLE layoffs_staging;
CREATE TABLE layoffs_staging
LIKE layoffs;
INSERT INTO layoffs_staging
SELECT *
FROM layoffs;
SELECT COUNT(*) FROM layoffs_staging;
SELECT *,
ROW_NUMBER() OVER(
PARTITION BY company,
location,
industry,
total_laid_off,
percentage_laid_off,
`date`,
stage,
country,
funds_raised_millions
) AS row_num
FROM layoffs_staging;
SELECT *
FROM (
    SELECT *,
    ROW_NUMBER() OVER(
        PARTITION BY company,
        location,
        industry,
        total_laid_off,
        percentage_laid_off,
        `date`,
        stage,
        country,
        funds_raised_millions
    ) AS row_num
    FROM layoffs_staging
) duplicates
WHERE row_num > 1;
-- STEP 3: IDENTIFY DUPLICATES
SELECT *
FROM (
    SELECT *,
    ROW_NUMBER() OVER(
        PARTITION BY company,
        location,
        industry,
        total_laid_off,
        percentage_laid_off,
        `date`,
        stage,
        country,
        funds_raised_millions
    ) AS row_num
    FROM layoffs_staging
) duplicates
WHERE row_num > 1;
CREATE TABLE layoffs_staging2 (
    company TEXT,
    location TEXT,
    industry TEXT,
    total_laid_off INT,
    percentage_laid_off TEXT,
    `date` TEXT,
    stage TEXT,
    country TEXT,
    funds_raised_millions INT,
    row_num INT
);
INSERT INTO layoffs_staging2
SELECT *,
ROW_NUMBER() OVER(
    PARTITION BY company,
    location,
    industry,
    total_laid_off,
    percentage_laid_off,
    `date`,
    stage,
    country,
    funds_raised_millions
) AS row_num
FROM layoffs_staging;
SELECT *
FROM layoffs_staging2
WHERE row_num > 1;
DELETE
FROM layoffs_staging2
WHERE row_num > 1;
SET SQL_SAFE_UPDATES = 0;
DELETE FROM layoffs_staging2
WHERE row_num > 1;
SET SQL_SAFE_UPDATES = 1;
SELECT COUNT(*)
FROM layoffs_staging2
WHERE row_num > 1;
SELECT COUNT(*) FROM layoffs_staging;
SELECT COUNT(*) FROM layoffs_staging2;
SELECT company
FROM layoffs_staging2;
UPDATE layoffs_staging2
SET company = TRIM(company);
SET SQL_SAFE_UPDATES = 0
SET SQL_SAFE_UPDATES = 1;
SELECT DISTINCT industry
FROM layoffs_staging2
ORDER BY industry;
SELECT DISTINCT country
FROM layoffs_staging2
ORDER BY country;
SELECT DISTINCT industry
FROM layoffs_staging2
WHERE industry LIKE 'Crypto%';
UPDATE layoffs_staging2
SET industry = 'Crypto'
WHERE industry LIKE 'Crypto%';
SELECT DISTINCT industry
FROM layoffs_staging2
WHERE industry LIKE 'Crypto%';
SELECT DISTINCT country
FROM layoffs_staging2
WHERE country LIKE 'United States%';
UPDATE layoffs_staging2
SET country = TRIM(TRAILING '.' FROM country)
WHERE country LIKE 'United States%';
SELECT DISTINCT country
FROM layoffs_staging2
WHERE country LIKE 'United States%';
SELECT *
FROM layoffs_staging2
WHERE industry IS NULL
   OR industry = '';
UPDATE layoffs_staging2
SET industry = NULL
WHERE industry = '';
SELECT *
FROM layoffs_staging2
WHERE industry = '';
SELECT *
FROM layoffs_staging2
WHERE industry IS NULL;
SELECT t1.company,
       t1.industry,
       t2.company,
       t2.industry
FROM layoffs_staging2 t1
JOIN layoffs_staging2 t2
     ON t1.company = t2.company
WHERE t1.industry IS NULL
  AND t2.industry IS NOT NULL;
  UPDATE layoffs_staging2 t1
JOIN layoffs_staging2 t2
     ON t1.company = t2.company
SET t1.industry = t2.industry
WHERE t1.industry IS NULL
  AND t2.industry IS NOT NULL;
  SELECT *
FROM layoffs_staging2
WHERE industry IS NULL;
SELECT
SUM(company IS NULL) AS company_nulls,
SUM(location IS NULL) AS location_nulls,
SUM(industry IS NULL) AS industry_nulls,
SUM(total_laid_off IS NULL) AS total_laid_off_nulls,
SUM(country IS NULL) AS country_nulls
FROM layoffs_staging2;
SELECT *
FROM layoffs_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;
SELECT COUNT(*)
FROM layoffs_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;
DELETE
FROM layoffs_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;
SELECT COUNT(*)
FROM layoffs_staging2;
SELECT COUNT(*) FROM layoffs;
SELECT COUNT(*) FROM layoffs_staging;
SELECT COUNT(*) FROM layoffs_staging2;
SELECT COUNT(*)
FROM layoffs_staging2
WHERE row_num > 1;
DROP TABLE layoffs_staging2;
CREATE TABLE layoffs_staging2 (
    company TEXT,
    location TEXT,
    industry TEXT,
    total_laid_off INT,
    percentage_laid_off TEXT,
    `date` TEXT,
    stage TEXT,
    country TEXT,
    funds_raised_millions INT,
    row_num INT
);
INSERT INTO layoffs_staging2
SELECT *,
ROW_NUMBER() OVER(
    PARTITION BY company,
    location,
    industry,
    total_laid_off,
    percentage_laid_off,
    `date`,
    stage,
    country,
    funds_raised_millions
) AS row_num
FROM layoffs_staging;
DELETE
FROM layoffs_staging2
WHERE row_num > 1;
SELECT COUNT(*)
FROM layoffs_staging2;
DESCRIBE layoffs_staging2;
UPDATE layoffs_staging2
SET `date` = STR_TO_DATE(`date`, '%m/%d/%Y');
ALTER TABLE layoffs_staging2
MODIFY COLUMN `date` DATE;
DESCRIBE layoffs_staging2;