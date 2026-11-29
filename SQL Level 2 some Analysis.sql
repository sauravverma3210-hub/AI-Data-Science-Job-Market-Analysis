select * from aids;

--  Q6. Salary Range by Experience Level
-- Find the average, minimum, and maximum salary for each experience level.

-- Concepts: GROUP BY, AVG(), MIN(), MAX()

 select experience_level ,round(avg(salary_usd),2) as average_salary ,
                          min(salary_usd) as minimum_salary ,
						  max(salary_usd) as maximum_salary
						  from aids 
						 group by experience_level;



-- 			Q7. Most Popular Employment Types
-- Find the number of job records for each employment type.

-- Requirements:
-- 1. Display employment type.
-- 2. Display total job records.
-- 3. Sort from highest to lowest.
-- Concepts: GROUP BY, COUNT(), ORDER BY


 select employment_type ,count(*) as Total_job_records from aids
        group by employment_type
		order by Total_job_records  desc;

		-- Q8. Salary Range by Job_title
-- Find the average, minimum, and maximum salary for each experience level.

-- Concepts: GROUP BY, AVG(), MIN(), MAX()
   select job_title,round(avg(salary_usd),2) as average_salary,
                    max(salary_usd) as maximum_salary,
					min(salary_usd) as minimum_salary
					 from aids
					 group by job_title
			 order by average_salary desc;


-- 			 Q9. Salary Comparison by Employment Type
-- Find the average salary for each employment type.

-- Requirements:
-- 1. Display employment type.
-- 2. Calculate average salary.
-- 3. Display total job records.
-- 4. Consider only employment types having more than 20 records.
-- 5. Sort by average salary descending.
-- Concepts: AVG(), COUNT(), GROUP BY, HAVING

  select employment_type,round(avg(salary_usd),2) as average_salary,
                         count(*) as total_job_records
						 from aids

				group by employment_type
				having count(*)> 20
				order by average_salary desc;
                     
   

-- 		Q9. Remote Work Analysis
-- Find the number of job records for each remote-work category.

-- Requirements:
-- 1. Display remote_ratio.
-- 2. Count total job records.
-- 3. Calculate the percentage contribution of each category to all job records.
-- 4. Sort by total job records descending.
-- Concepts: COUNT(), GROUP BY, percentage calculation.

    
      SELECT
    remote_ratio,
    COUNT(*) AS total_jobs,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(),
        2
    ) AS percentage
FROM aids
GROUP BY remote_ratio
ORDER BY total_jobs DESC; 


-- 			  Q10. Education vs Salary
-- Find the average salary for each education level.

-- Requirements:
-- 1. Display education level.
-- 2. Calculate average salary.
-- 3. Count total job records.
-- 4. Show only education levels with more than 10 records.
-- 5. Sort by average salary descending.
-- Concepts: AVG(), COUNT(), HAVING, ORDER BY

    select education_level ,
	       round(avg(salary_usd),2) as average_salary,
		   count(*) as total_job_records
		   from aids
		 group by education_level
		 having count(*)>=10
		 order by average_salary desc;
		   
		   


    
   



		
		
						 
						 



   
   