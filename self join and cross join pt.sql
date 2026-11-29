CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    manager_id INT,
    department_id INT,
    salary INT,
    city VARCHAR(50)
);

INSERT INTO employees VALUES
(1, 'Rahul', NULL, 101, 90000, 'Delhi'),
(2, 'Amit', 1, 101, 70000, 'Delhi'),
(3, 'Priya', 1, 102, 65000, 'Mumbai'),
(4, 'Neha', 2, 101, 50000, 'Delhi'),
(5, 'Karan', 2, 102, 45000, 'Mumbai'),
(6, 'Sneha', 3, 102, 60000, 'Mumbai'),
(7, 'Vikash', 3, 103, 55000, 'Bangalore'),
(8, 'Anjali', 4, 103, 48000, 'Bangalore');

 select * from employees;

 CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    referred_by INT,
    city VARCHAR(50)
);

INSERT INTO customers VALUES
(1, 'Arjun', NULL, 'Delhi'),
(2, 'Rohan', 1, 'Delhi'),
(3, 'Simran', 1, 'Mumbai'),
(4, 'Meera', 2, 'Delhi'),
(5, 'Kabir', 3, 'Mumbai'),
(6, 'Ishita', 2, 'Bangalore'),
(7, 'Dev', 4, 'Delhi'),
(8, 'Pooja', 5, 'Mumbai');

 select * from customers;


 CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price INT
);


 INSERT INTO products VALUES
(1, 'Laptop', 'Electronics', 60000),
(2, 'Monitor', 'Electronics', 15000),
(3, 'Keyboard', 'Accessories', 2000),
(4, 'Mouse', 'Accessories', 1500),
(5, 'Tablet', 'Electronics', 30000),
(6, 'Headphones', 'Accessories', 2500),
(7, 'Smartphone', 'Electronics', 45000),
(8, 'Webcam', 'Accessories', 3000);

 select * from products;


 CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    marks INT,
    course VARCHAR(50)
);




 INSERT INTO students VALUES
(1, 'Aman', 90, 'CS'),
(2, 'Riya', 85, 'IT'),
(3, 'Kunal', 90, 'CS'),
(4, 'Sakshi', 75, 'IT'),
(5, 'Aditya', 85, 'CS'),
(6, 'Nisha', 70, 'AI'),
(7, 'Rahul', 75, 'AI'),
(8, 'Tanya', 95, 'IT');


  select * from students;


  CREATE TABLE sizes (
    size_id INT PRIMARY KEY,
    size_name VARCHAR(10)
);

 INSERT INTO sizes VALUES
(1, 'Small'),
(2, 'Medium'),
(3, 'Large'),
(4, 'XL');

  SELECT * FROM employees;
SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM students;
SELECT * FROM sizes;


--    Level 1 — Easy
-- Q1. Employee & Manager

-- Find each employee's name along with their manager's name.

-- Tables: employees

select * from employees;

select e.employee_name as employee,m.employee_name as manager from employees e
     join employees m
	 on e.manager_id=m.employee_id;


--   Q2. Same City Customers

-- Find pairs of customers who live in the same city.

-- Display:
-- - Customer 1 name
-- - Customer 2 name
-- - City
-- Don't display a customer paired with themselves or duplicate pairs.

-- Tables: customers

select * from customers;

select c1.customer_name as customer1, c2.customer_name as customer2,c1.city from customers c1 
                      join customers c2
					  on c1.city=c2.city
					  AND c1.customer_id < c2.customer_id;

--  Q3. Same Marks

-- Find pairs of students who have the same marks.

-- Display:
-- - Student 1
-- - Student 2
-- - Marks
-- Don't display duplicate pairs.

-- Tables: students

select * from students;

select c1.student_name as student1 , c2.student_name as student2 ,c1.course,c1.marks from students c1 
                                  join 
						 students c2
						 on c1.marks=c2.marks
						 and c1.student_id<c2.student_id;

-- 			Q4. Customer Referrals

-- Find the customers who were referred by another customer.

-- Display:
-- - Customer name
-- - Referrer's name
-- Tables: customers
 select * from customers;

 select c1.customer_name as customer ,c2.customer_name as referred_by,c1.city from 
            customers c1
			join customers c2
		on c1.referred_by=c2.customer_id;

-- 		Level 2 — Easy to Medium
-- Q5. Employees Earning More Than Their Managers

-- Find employees who earn more than their managers.  

-- Display:
-- - Employee name                            
-- - Employee salary
-- - Manager name
-- - Manager salary
-- Tables: employees

 select * from employees;

 select e.employee_name as employee , e.salary ,m.employee_name as manager ,m.salary from 
                  employees e
				  join employees m
				  on e.manager_id=m.employee_id
				  and e.salary>m.salary;

	  

				

	 

	



   



  




 

 





