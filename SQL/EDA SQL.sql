-- EXPLORATORY DATA ANALYSIS

SELECT *
FROM layoffs_stafing2;

SELECT MAX(total_laid_off), MAX(percentage_laid_off)
FROM layoffs_stafing2;

SELECT *
FROM layoffs_stafing2
WHERE percentage_laid_off = 1
ORDER BY funds_raised_millions DESC
;
SELECT company, SUM(total_laid_off)
FROM layoffs_stafing2
group by company
ORDER BY 2 DESC;

SELECT MIN(`date`), MAX(`date`)
FROM layoffs_stafing2
;

SELECT industry, SUM(total_laid_off)
FROM layoffs_stafing2
group by industry
ORDER BY 2 DESC;

SELECT YEAR(`date`), SUM(total_laid_off)
FROM layoffs_stafing2
group by YEAR(`date`)
order by 1 desc;

SELECT MONTH(`date`) AS MONTH, SUM(total_laid_off)
FROM layoffs_stafing2
WHERE MONTH IS NOT NULL
GROUP BY MONTH
ORDER BY 1 asc;


SELECT company,YEAR(`date`), sum(total_laid_off)
FROM layoffs_stafing2
GROUP BY company, YEAR(`date`)
order by 3 DESC; 

WITH Company_Year (company, years, total_laid_off)AS
(
SELECT company,YEAR(`date`), sum(total_laid_off)
FROM layoffs_stafing2
GROUP BY company, YEAR(`date`)
), Company_Year_RAnk AS
(SELECT *, 
dense_rank() over (PARTITION BY years ORDER BY total_laid_off DESC) AS ranking
FROM Company_Year
WHERE years is not null
)
SELECT
* FROM Company_Year_Rank
WHERE Ranking <=5;
