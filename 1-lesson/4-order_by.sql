-- ORDER BY
select *
from employee_demographics
order by gender desc,age desc #降序
;

-- 速记（从1开始）
select *
from employee_demographics
order by 5 desc,4 desc #降序
;

select *
from employee_demographics
order by age,gender
;