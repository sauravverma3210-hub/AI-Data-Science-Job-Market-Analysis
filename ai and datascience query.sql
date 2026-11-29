select * from aids

-- Question 1:

-- Find the top 10 most common job titles in the AI and Data Science job market.

-- Requirements:
-- 1. Display job title.
-- 2. Display total number of records for each job title.
-- 3. Sort by highest number of records.
-- 4. Return only the top 10.

   select job_title, count(job_title) as jobs_opening from aids
    group by job_title
	order by jobs_opening desc
	limit 10;

-- 	Question 2:

-- Find the average salary for each experience level.

-- Requirements:
-- 1. Display experience level.
-- 2. Display average salary.
-- 3. Sort from highest to lowest average salary.


select experience_level ,round(avg(salary_usd),3) as avg_salary from aids
       group by experience_level 
	   order by avg_salary desc
	   limit 10;


-- 	   Question 3:

-- Find the top 5 industries with the highest number of job records.

-- Requirements:
-- 1. Display industry.
-- 2. Display total jobs.
-- 3. Sort in descending order.
  select industry,count(industry) as Total_jobs from aids
    group by industry 
	order by Total_jobs desc
	limit 5;


--      Question 4: Highest-paying Job Titles
-- Find the top 10 job titles offering the highest average salaries.

-- Requirements:
-- 1. Display job title.
-- 2. Calculate average salary.
-- 3. Consider only job titles having at least 10 records.
-- 4. Sort by average salary (highest first).
-- 5. Return the top 10.
-- Concepts: GROUP BY, AVG(), HAVING, ORDER BY, LIMIT.

 select job_title,round(avg(salary_usd),3) as average_salary from aids
 group by job_title
 having count(job_title)>=10
 order  by average_salary  desc
 limit 10;

--   Question 5: Salary Comparison Across Industries
-- Find industries where the average salary is greater than $100,000.

-- Requirements:
-- 1. Display industry.
-- 2. Display average salary.
-- 3. Display total number of job records.
-- 4. Consider only industries having more than 20 job records.
-- 5. Sort by average salary in descending order.
-- Concepts: GROUP BY, AVG(), COUNT(), HAVING.

 select industry,round(avg(salary_usd),3) as avg_salary,count(*)  as total_jobs from aids
    group by industry
	having count(*)>=20 and
	 AVG(salary_usd) > 100000
	order by avg_salary desc;
	
     

   


	  


	




































	

   