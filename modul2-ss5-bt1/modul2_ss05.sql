CREATE DATABASE sql_ss05;
USE sql_ss05;
CREATE TABLE employees_02(
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(50) NOT NULL ,
    department VARCHAR(50) NOT NULL ,
    salary DECIMAL(10)
);
 INSERT INTO employees_02(full_name, department, salary)
 VALUES ('Nguyen van A', 'HR', 10000000),
        ('Nguyen thi B', 'IT', 15000000),
        ('Duong van C', 'Ke toan', 17000000),
        ('Dam van D', 'HR', 20000000),
        ('Ngo thi E', 'IT', 18000000),
        ('vu van F', 'Ke toan', 11000000),
        ('Dam thi G', 'HR', 12000000),
        ('Hoang van H', 'IT', 9000000),
        ('Nguyen dinh J', 'Ke toan', 19000000),
        ('Nguyen anh K', 'HR', 14000000);
SELECT * FROM employees_02;
-- Nhóm các nv chung phòng ban lại với nhau
SELECT COUNT(emp_id),department
FROM employees_02
GROUP BY department;
-- Lương t.bình của mỗi phòng ban
SELECT AVG(salary),department
FROM employees_02
GROUP BY department;
-- phòng ban có trên 3 n.viên
SELECT COUNT(emp_id),department
FROM employees_02
GROUP BY department
HAVING COUNT(emp_id) > 3;
-- các phòng ban có lương t.bình > 12tr
SELECT AVG(salary),department
FROM employees_02
GROUP BY department
HAVING AVG(salary) > 14000000;
