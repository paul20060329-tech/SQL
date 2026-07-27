-- data_cleaning

select *
from layoffs
;

-- 1.Remove Duplicates
-- 2.standarize the data
-- 3.null values or blank values
-- 4.remove any colums (i dont want)

create table layoffs_staging
like layoffs
;

select *
from layoffs__staging
;

insert layoffs_staging
select *
from layoffs
;

/* 
select * ,row_number() over(partition by company,industry,total_laid_off,percentage_laid_off,'data')as row_num
from layoffs_staging
;
*/

with duplicate_cte as
(
select * ,row_number() over(partition by company,location,industry,total_laid_off,percentage_laid_off,`date`,stage,country,funds_raised_millions)as row_num
from layoffs_staging
)
select *
from duplicate_cte
where row_num > 1
;

select *
from layoffs_staging
where company = 'Casper'
;

CREATE TABLE `layoffs_staging_2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

select *
from layoffs_staging_2
where row_num > 1
;

insert into layoffs_staging_2
select * ,row_number() over(partition by company,location,industry,total_laid_off,percentage_laid_off,`date`,stage,country,funds_raised_millions)as row_num
from layoffs_staging
;

delete
from layoffs_staging_2
where row_num > 1
;

select *
from layoffs_staging_2
;

-- standardizing data、

select distinct company,trim(company)
from layoffs_staging_2
;

update layoffs_staging_2
set company=trim(company)
;

select distinct industry
from layoffs_staging_2
order by 1 asc
;

select distinct industry
from layoffs_staging_2
;

update layoffs_staging_2
set industry = 'Crypto'
where industry like 'Crypto%'
;

select *
from layoffs_staging_2
;

select distinct country
from layoffs_staging_2
where country like 'United States%'
;

select distinct country,trim(trailing '.' from country)
from layoffs_staging_2
order by 1
;

update layoffs_staging_2
set country = trim(trailing '.' from country)
where country like 'United States%'
;

select `date`
from layoffs_staging_2
;

update layoffs_staging_2
set `date` = STR_TO_DATE(`date`,'%m/%d/%Y')
;

alter table layoffs_staging_2
modify column `date` date
;

select *
from layoffs_staging_2
where total_laid_off is null
and percentage_laid_off is null
;

update layoffs_staging_2
set industry = null
where industry is null
or industry = ''
;

select *
from layoffs_staging_2
where industry is null
or industry=''
;

select *
from layoffs_staging_2
where company like 'bally%'
;

select t1.industry,t2.industry
from layoffs_staging_2 as t1
join layoffs_staging_2 as t2
	on t1.company = t2.company
where (t1.industry is null or t1.industry = '') and t2.industry is not null
;

-- 用众数去进行缺失值处理
update layoffs_staging_2 as t1
join layoffs_staging_2 as t2
	on t1.company = t2.company
set t1.industry = t2.industry
where t1.industry is null 
and t2.industry is not null
;

select *
from layoffs_staging_2
;

select *
from layoffs_staging_2
where total_laid_off is null
and percentage_laid_off is null
;

delete
from layoffs_staging_2
where total_laid_off is null
and percentage_laid_off is null
;

select *
from layoffs_staging_2
;

alter table layoffs_staging_2
drop column row_num
;