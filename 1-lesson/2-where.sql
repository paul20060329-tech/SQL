select *
from employee_demographics
where first_name = 'leslie'
;

select *
from employee_salary
where salary >= 70000
;

select *
from employee_demographics
where gender != 'female'
;

select *
from employee_demographics
where birth_date >= 1975-01-01
;

-- AND OR NOT -- LOGICAL OPRATORS
select *
from employee_demographics
where birth_date >= 1975-01-01 
and gender = 'male'
;

-- LIKE STATEMENT
-- % and _
# 
select *
from employee_demographics
where first_name like 'a%'
;

select *
from employee_demographics
where birth_date like '198%'
;

