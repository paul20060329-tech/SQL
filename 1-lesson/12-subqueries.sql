-- subqueries

select *
from employee_demographics
where employee_id in
				(select employee_id
					from employee_salary
					where dept_id =1)
;

SELECT 
    first_name,
    salary,
    (SELECT AVG(salary) FROM employee_salary) AS avg_salary,
    CASE
        WHEN salary > (SELECT AVG(salary) FROM employee_salary) THEN 'high'
        ELSE 'low'
    END AS salary_level
FROM employee_salary
order by salary_level desc 
;

select gender,avg(age),max(age),min(age),count(age),std(age)
from employee_demographics
group by gender
;

select avg(max_age)
from
(select 
	gender,avg(age) as avg_age,
	max(age) as max_age,
	min(age) as min_age,
	count(age) as count_age,
	std(age) as std_age
from employee_demographics
group by gender) as agg_table
;