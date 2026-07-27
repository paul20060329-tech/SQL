select *
from employee_demographics
;

select *
from employee_salary
;

-- innerjoin

select *
from employee_demographics
join employee_salary
	on  employee_demographics.employee_id =  employee_salary.employee_id
;

select dm.employee_id,age,occupation #MySQL 会自动去两张表里找，发现 salary 里有，就用它，规范一点应该是sal.occupation
from employee_demographics dm
join employee_salary sal
	on  dm.employee_id =  sal.employee_id
;

-- left join
-- right join
select *
from employee_demographics as dm
right join employee_salary as sal
	on dm.employee_id = sal.employee_id
;

-- self join

select emp1.employee_id as emp_santa,
emp1.first_name as first_name_santa,
emp1.last_name as first_last_santa,
emp2.employee_id as emp_id,
emp2.first_name as first_name_emp,
emp2.last_name as first_last_emp
from employee_salary as emp1
join employee_salary as emp2
	on emp1.employee_id +1 = emp2.employee_id
;

-- joining multipile tables together

select *
from employee_demographics as dm
join employee_salary as sal
	on  dm.employee_id =  sal.employee_id
inner join parks_departments as pd
	on sal.dept_id = pd.department_id
;

select *
from parks_departments
;