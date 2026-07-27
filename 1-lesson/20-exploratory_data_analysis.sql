-- exploratory data analysis

select *
from layoffs_staging_2
;

select max(total_laid_off),max(percentage_laid_off),min(total_laid_off),min(percentage_laid_off)
from layoffs_staging_2
;

select *
from layoffs_staging_2
where percentage_laid_off = 1
order by funds_raised_millions desc
;

select company,sum(total_laid_off)
from layoffs_staging_2
group by company #把数据表中 company 字段值相同的行，合并成一组
order by 2 desc	
;

select min(`date`) as first_date,max(`date`) as last_date
from layoffs_staging_2
;

select industry,sum(total_laid_off)
from layoffs_staging_2
group by industry #把数据表中 industry 字段值相同的行，合并成一组
order by 2 desc	
;

select country,sum(total_laid_off)
from layoffs_staging_2
group by country
order by 2 desc	
;

select year(`date`),sum(total_laid_off)
from layoffs_staging_2
group by year(`date`)
order by 1 desc	
;

select stage,sum(total_laid_off)
from layoffs_staging_2
group by stage
order by 2 desc	
;

select company,avg(percentage_laid_off)
from layoffs_staging_2
group by company
order by 1 asc
;

select substring(`date`,1,7) as `month`,sum(total_laid_off)
from layoffs_staging_2
where substring(`date`,1,7) is not null
group by `month`
order by 1 asc
;

with rolling_total as
(
select substring(`date`,1,7) as `month`,sum(total_laid_off) as total_off
from layoffs_staging_2
where substring(`date`,1,7) is not null
group by `month`
order by 1 asc
)
select `month`,total_off,sum(total_off) over(order by `month`) as rolling_total
from rolling_total
;

select company,sum(total_laid_off)
from layoffs_staging_2
group by company
order by 2 desc
;

select company,year(`date`),sum(total_laid_off)
from layoffs_staging_2
group by company,year(`date`)
order by 3 desc
;

with company_year(company,years,total_laid_off) as
(
select company,year(`date`),sum(total_laid_off)
from layoffs_staging_2
group by company,year(`date`)
),
company_year_rank as #这里省略了with子函数语句
(
select *,dense_rank() over(partition by years order by total_laid_off desc) as ranking
from company_year
where years is not null
)
select *
from company_year_rank
where ranking <=5
;