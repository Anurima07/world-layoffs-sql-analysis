SELECT COUNT(*)
FROM layoffs_staging2;
SELECT COUNT(*)
FROM layoffs_staging2
WHERE row_num > 1;
SELECT DISTINCT country
FROM layoffs_staging2
WHERE country LIKE 'United States%';
SELECT DISTINCT industry
FROM layoffs_staging2
WHERE industry LIKE 'Crypto%';
SELECT
SUM(company IS NULL) AS company_nulls,
SUM(location IS NULL) AS location_nulls,
SUM(industry IS NULL) AS industry_nulls,
SUM(total_laid_off IS NULL) AS total_laid_off_nulls,
SUM(country IS NULL) AS country_nulls
FROM layoffs_staging2;
DESCRIBE layoffs_staging2;
SELECT
MIN(`date`) AS first_date,
MAX(`date`) AS last_date
FROM layoffs_staging2;
SELECT *
FROM layoffs_staging2
WHERE total_laid_off < 0;
SELECT COUNT(*)
FROM layoffs_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;