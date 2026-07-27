-- window functions

select gender,avg(salary) as avg_salary
from employee_demographics as dem
join employee_salary as sal
	on dem.employee_id =sal.employee_id
group by gender
;

select 
	concat(dem.first_name,' ',dem.last_name) as full_name,gender,
	avg(salary) over(partition by gender) as base_gender_avg_salary
from employee_demographics as dem
join employee_salary as sal
	on dem.employee_id =sal.employee_id
;

select 
	concat(dem.first_name,' ',dem.last_name) as full_name,gender,
	sum(salary) over(partition by gender) as base_gender_avg_salary
from employee_demographics as dem
join employee_salary as sal
	on dem.employee_id =sal.employee_id
;

select 
	concat(dem.first_name,' ',dem.last_name) as full_name,gender,
	sum(salary) over(partition by gender order by dem.employee_id) as rolling_total,
	salary
from employee_demographics as dem
join employee_salary as sal
	on dem.employee_id =sal.employee_id
;

select 
	concat(dem.first_name,' ',dem.last_name) as full_name,
    gender,
	row_number() over(partition by gender order by salary desc) as row_num,
    rank() over(partition by gender order by salary desc) as rank_num,
    dense_rank() over(partition by gender order by salary desc) as dense_rank_num,
    dem.employee_id,
	salary
from employee_demographics as dem
join employee_salary as sal
	on dem.employee_id =sal.employee_id
;
