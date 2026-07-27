-- case statements

select first_name,
last_name,
age,
case
	when age<= 30 then 'young' 
    when age between 31 and 51 then 'middle_aged'
    when age>51 then 'old'
end as age_status  #别名放END后
from employee_demographics;

-- Pay Increase and Bonus
-- <50000 = 5%
-- >50000 = 7%
-- finance = 10% bonus

select concat(first_name, last_name) as full_name,salary,
case
	when salary < 50000 then salary+salary*0.05
	when salary >= 50000 then salary+salary*0.07
end as new_salary,
case
	when dept_id =6 then salary * 0.1
end as bonus
from employee_salary;

select *
from employee_salary
;
select *
from parks_departments
;

