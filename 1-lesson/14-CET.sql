-- CTEs

with cte_example(gender,avg_sal,max_sal,min_sal,count_salary) as
(
select gender,avg(salary)as avg_sal,max(salary)as max_sal,min(salary)as min_sal,count(salary)as count_sal
from employee_demographics as dem
join employee_salary as sal
	on dem.employee_id =sal.employee_id
group by gender
)
select *
from cte_example
;

select avg(avg_sal)
from
(
select gender,avg(salary)as avg_sal,max(salary)as max_sal,min(salary)as min_sal,count(salary)as count_sal
from employee_demographics as dem
join employee_salary as sal
	on dem.employee_id =sal.employee_id
group by gender
) as example_subquery
;

with cte_example_1 as
(
select employee_id,gender,birth_date
from employee_demographics as dem
where dem.birth_date > '1985-01-01'
),
cte_example_2 as
(
select employee_id,salary
from employee_salary
where salary > 50000
)

select *
from cte_example_1
join cte_example_2
	on cte_example_1.employee_id = cte_example_2.employee_id
;