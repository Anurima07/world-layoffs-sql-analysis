#EDA 1: Maximum Layoffs
SELECT MAX(total_laid_off) AS max_layoffs
FROM layoffs_staging2;
#EDA 2: Companies with 100% Layoffs
SELECT company,
       total_laid_off,
       percentage_laid_off
       
FROM layoffs_staging2
WHERE percentage_laid_off = 1
ORDER BY total_laid_off DESC;
#EDA 3: Top 10 Companies by Total Layoffs
SELECT company,
       SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging2
GROUP BY company
ORDER BY total_layoffs DESC
LIMIT 10;
#EDA 4: Top Industries Affected
SELECT industry,
       SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging2
GROUP BY industry
ORDER BY total_layoffs DESC;

#EDA 5: Top Countries by Layoffs
SELECT country,
       SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging2
GROUP BY country
ORDER BY total_layoffs DESC;

#EDA 6: Layoffs by Year
SELECT YEAR(`date`) AS year,
       SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging2
GROUP BY YEAR(`date`)
ORDER BY year;

#EDA 7: Monthly Layoff Trend
SELECT DATE_FORMAT(`date`, '%Y-%m') AS month,
       SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging2
GROUP BY month
ORDER BY month;

#EDA 8: Rolling Total
WITH monthly_totals AS (
    SELECT DATE_FORMAT(`date`, '%Y-%m') AS month,
           SUM(total_laid_off) AS total_layoffs
    FROM layoffs_staging2
    GROUP BY month
)
SELECT month,
       total_layoffs,
       SUM(total_layoffs)
       OVER(ORDER BY month) AS rolling_total
FROM monthly_totals;

#EDA 9: Layoffs by Funding Stage
SELECT stage,
       SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging2
GROUP BY stage
ORDER BY total_layoffs DESC;

#EDA 10: Top Companies Per Year
WITH company_year AS (
    SELECT company,
           YEAR(`date`) AS year,
           SUM(total_laid_off) AS total_layoffs
    FROM layoffs_staging2
    GROUP BY company, year
),
company_rank AS (
    SELECT *,
           DENSE_RANK() OVER(
               PARTITION BY year
               ORDER BY total_layoffs DESC
           ) AS ranking
    FROM company_year
)
SELECT *
FROM company_rank
WHERE ranking <= 5;




