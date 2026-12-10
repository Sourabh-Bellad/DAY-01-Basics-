show DATABASES;

USE practice_db;
SELECT DATABASE();

SELECT first_name, last_name, job_title, salary
from employees
where dept_id = 1
order by salary DESC;

-- How many employees are in each dept_id? Show the largest department first.
select dept_id, COUNT(*) AS emp_count
from  employees
GROUP BY dept_id
order by emp_count desc;

-- Show the average salary per dept_id, only for departments where the average is above 600000.

 
show databases;
use practice_db;

select dept_id, ROUND(AVG(salary),0) As Avg_salary
from employees
GROUP by dept_id
having AVG(salary) >600000
ORDER BY Avg_salary desc;

-- TOTAL AND GROUPS
SELECT dept_id, COUNT(*)   As emp_count,
Avg(Salary) As avg_salary
from employees
GROUP by dept_id
having count(*) > 3
ORDER BY emp_count desc;

-- How many orders are there in each status?

show tables;
describe orders;

select status, count(*) as orders_count
from orders 
group by status 
order by orders_count desc;

-- What is the total revenue (quantity x unit_price) from order_items?

describe order_items;

SELECT SUM(quantity * unit_price) As total_revenue
from order_items;

-- "only departments whose total is above X"

SELECT order_id, SUM(quantity * unit_price) As orders_total
from order_items
group by order_id
having sum(quantity * unit_price) >10000;

-- How many employees are there in total, how many have a commission, and how many do not? (Hint: COUNT(*) vs COUNT(column).)
describe  employees;

SELECT count(*) As all_rows, count(commission) As with_commission,
count(*) - count(commission) As without_commission
from employees;