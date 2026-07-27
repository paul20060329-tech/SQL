select gender,avg(age),max(age),min(age),std(age),count(age)
from employee_demographics
group by gender
;

select occupation,salary
from employee_salary
group by occupation,salary
;

