-- Stored Procedures

create procedure large_salaries()
select *
from employee_salary
where salary >= 50000
;

call large_salaries()
;

# delimiter 分隔符
# 临时修改 MySQL 的语句结束符，防止存储过程内部的分号 ; 提前让 MySQL 误以为代码写完了
DELIMITER //
#如果存储过程已存在，先删除它
DROP PROCEDURE IF EXISTS large_salaries2//

create procedure large_salaries2()
begin
	select *
	from employee_salary
	where salary >= 50000
	;
	select *
	from employee_salary
	where salary >= 10000
	;
end //

DELIMITER ;

call large_salaries2()
;

# ---------------------------------------------

-- 重置分隔符
DELIMITER //

drop procedure if exists large_salaries3;

create procedure large_salaries3(IN paul int)
begin
	select salary
	from employee_salary
    where employee_id = paul;
end //

-- 恢复默认分隔符
DELIMITER ;

-- 调用存储过程（传入员工ID=1）
call large_salaries3(1);


DELIMITER //
-- IN：输入员工ID  
-- OUT：输出工资

CREATE PROCEDURE get_salary(IN emp_id INT, OUT emp_salary DECIMAL(10,2))# DECIMAL(M, D)：M=10：数字总长度为 10 位（整数 + 小数合起来最多 10 位）；D=2：小数部分固定占 2 位；整数部分最大位数 = 10-2 = 8 位。
BEGIN
	-- 把查询到的工资 赋值给OUT参数 emp_salary
	SELECT salary
    FROM employee_salary 
    WHERE employee_id = emp_id
    ;
END //

DELIMITER ;

-- 调用步骤：
-- 1. 定义一个变量 @sal 接收结果
-- 2. 调用存储过程
CALL get_salary(1, @sal); #@sal：用户变量，属于输出 / 输出参数，用来接收存储过程返回的薪资结果；

-- 3. 查看返回的工资
SELECT @sal AS 员工工资;
