create database employeedb;
use employeedb;

create table if not exists departmentdb(
department_id int primary key,
department_name varchar(100)
);
create table if not exists locationdb(
location_id int primary key,
location_name varchar(30)
);
create table if not exists employeedb(
employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    gender enum('m','f'),
    age INT,
    hire_date DATE,
    designation VARCHAR(50),
    salary DECIMAL(10, 2),
    department_id INT,
    location_id INT,
    foreign key(department_id)references departmentdb(department_id),
    foreign key(location_id)references locationdb(location_id)
    );

INSERT INTO departmentdb(department_id, department_name) VALUES
(1, 'Software Development'),
(2, 'Marketing'),
(3, 'Data Science'),
(4, 'Human Resources'),
(5, 'Product Management'),
(6, 'Content Creation'),
(7, 'Finance'),
(8, 'Design'),
(9, 'Research and Development'),
(10, 'Customer Support'),
(11, 'Business Development'),
(12, 'IT'),
(13, 'Operations');

INSERT INTO locationdb(location_id,location_name) VALUES
(1,'Chennai'),
(2,'Bangalore'),
(3,'Hyderabad'),
(4,'Pune');

INSERT INTO employeedb (employee_id, employee_name, gender, age, hire_date, designation, department_id, location_id, salary) VALUES
(5001, 'Vihaan Singh', 'M', 27, '2015-01-20', 'Data Analyst', 3, 4, 60000),
(5002, 'Reyansh Singh', 'M', 31, '2015-03-10', 'Network Engineer', 12, 1, 80000),
(5003, 'Aaradhya Iyer', 'F', 26, '2015-05-20', 'Customer Support Executive', 10, 2, 45000),
(5004, 'Kiara Malhotra', 'F', 29, '2015-07-05', NULL, 8, 3, 70000),
(5005, 'Anvi Chaudhary', 'F', 25, '2015-09-11', 'Business Development Executive', 11, 1, 55000),
(5006, 'Dhruv Shetty', 'M', 28, '2015-11-20', 'UI Developer', 8, 2, 65000),
(5007, 'Anushka Singh', 'F', 32, '2016-01-15', 'Marketing Manager', 2, 3, 90000),
(5008, 'Diya Jha', 'F', 27, '2016-03-05', 'Graphic Designer', 8, 4, 70000),
(5009, 'Kiaan Desai', 'M', 30, '2016-05-20', 'Sales Executive', 11, 3, 55000),
(5010, 'Atharv Yadav', 'M', 29, '2016-07-10', 'Systems Administrator', 12, 4, 80000),
(5011, 'Saanvi Patel', 'F', 28, '2016-09-20', 'Marketing Analyst', 2, 1, 60000),
(5012, 'Myra Verma', 'F', 26, '2016-11-05', 'Operations Manager', 13, 2, 95000),
(5013, 'Arnav Rao', 'M', 33, '2017-01-20', 'Customer Success Manager', 10, 3, 75000),
(5014, 'Vihaan Mohan', 'M', 30, '2017-03-10', 'Supply Chain Analyst', 10, 2, 60000),
(5015, 'Ishaan Kumar', 'M', 27, '2017-05-20', 'Financial Analyst', 7, 1, 85000),
(5016, 'Zoya Khan', 'F', 31, '2017-07-05', 'Legal Counsel', 4, 4, 100000),
(5017, 'Kabir Nair', 'M', 28, '2017-09-11', 'IT Support Specialist', 12, 2, 80000),
(5018, 'Ishan Mishra', 'M', 25, '2017-11-20', 'Research Scientist', 9, 3, 75000),
(5019, 'Ishika Patel', 'F', 29, '2018-01-15', 'Talent Acquisition Specialist', 4, 4, 55000),
(5020, 'Aarav Nair', 'M', 32, '2018-03-05', 'Software Engineer', 1, 1, 90000),
(5021, 'Advik Kapoor', 'M', 26, '2018-05-20', 'Finance Analyst', 7, 3, 85000),
(5022, 'Aadhya Iyengar', 'F', 28, '2018-07-10', 'HR Specialist', 4, 4, 60000),
(5023, 'Anika Paul', 'F', 30, '2018-09-20', 'Public Relations Specialist', 2, 2, 70000),
(5024, 'Aryan Shetty', 'M', 27, '2018-11-05', 'Product Manager', 5, 1, 95000),
(5025, 'Avni Iyengar', 'F', 31, '2019-01-20', 'Data Scientist', 3, 4, 100000),
(5026, 'Vivaan Singh', 'M', 29, '2019-03-10', 'Business Analyst', 3, 2, 75000),
(5027, 'Ananya Paul', 'F', 32, '2019-05-20', 'Content Writer', 6, 3, 60000),
(5028, 'Anaya Kapoor', 'F', 26, '2019-07-05', 'Event Coordinator', 6, 1, 60000),
(5029, 'Arjun Kumar', 'M', 33, '2019-09-11', 'Quality Assurance Analyst', 12, 2, 80000),
(5030, 'Sara Iyer', 'F', 28, '2019-11-20', 'Project Manager', 5, 1, 90000);

select distinct salary
from Employeedb;

select age as employee_age,salary asemployee_salary
from employeedb;

select salary from employeedb
where salary >50000 and hire_date<'2026-01-01';

select*from employeedb

where designation is not null or designation=' data scientist';

select *from employeedb
order by department_id asc,salary desc;

select *from  employeedb
where hire_date >='2018-01-01' and hire_date <'2019-01-01'
limit 5; 

SELECT SUM(e.salary) AS total_finance_salary
FROM employeedb e
JOIN departmentdb d ON e.department_id = d.department_id
WHERE d.department_name = 'Finance';

 select location_id,max(salary) as  max_salary
 from employeedb
 group by location_id;
 
 select designation,avg(salary)as ave_salary
 from employeedb
 where designation like 'Analyst'
 group by designation;
 
 select department_id, count(*) as  employee_count
 from employeedb
 group by department_id
 having count(*)< 3;
 
 select location_id,avg( age) as ave_female_age
 from employeedb
 where gender ='female'
 group by location_id
 having avg(age) <30;
 
SELECT e.employee_name, e.designation, d.department_name
FROM employeedb e
INNER JOIN departmentdb d
  ON e.department_id = d.department_id;
  
 SELECT d.department_name, COUNT(e.employee_id) AS total_employees
FROM departmentdb d
LEFT JOIN employeedb e
  ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

select*from locationdb;
select l.location_name,count(employee_name)as total_employees
from locationdb d
right join employeedb e
   on l.location_id = e.location_id
 group by l.location_id,l.location_name;  
 
 SELECT 
    d.department_name,
    l.location_name
FROM departmentdb d
CROSS JOIN locations l;
 
SELECT e1.employee_name AS employee_1,
       e2.employee_name AS employee_2,
       e1.department_id
FROM employeedb e1
JOIN employeedb e2
  ON e1.department_id = e2.department_id
 AND e1.employee_id < e2.employee_id;
 
 select employee_name,department_id,salary,
 rank()over (order by salary desc)as salary_rank
 from employeedb;
 
 SELECT e.employee_name,
       e.department_id,
       d.department_name,
       e.salary,
       DENSE_RANK() OVER (
           PARTITION BY e.department_id
           ORDER BY e.salary DESC
       ) AS dept_salary_dense_rank
FROM employeedb e
LEFT JOIN departmentdb d
  ON e.department_id = d.department_id;

SELECT
    loc.location_id,
    loc.location_name,
    emp.Employee_name
FROM Employeedb AS emp
RIGHT JOIN Locationdb AS loc
    ON emp.location_id = loc.location_id
ORDER BY loc.location_name, emp.Employee_name;

SELECT
    dept.department_id,
    dept.department_name,
    loc.location_id,
    loc.location_name
FROM Departmentdb AS dept
CROSS JOIN Locationdb AS loc
ORDER BY dept.department_name, loc.location_name;

  SELECT e.employee_name,
       e.department_id,
       d.department_name,
       e.salary,
       SUM(e.salary) OVER (
           PARTITION BY e.department_id
           ORDER BY e.employee_id
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS running_total_salary
FROM employeedb e
LEFT JOIN departmentdb d
  ON e.department_id = d.department_id;