select * from employee;

 with avg_department_salary as(
   select * ,
   avg(salary) over(
  partition by department
   )
   as avg_salary
   from employee
   
 )
 select * from avg_department_salary 
  where avg_salary>65000;


  select *,
  max(salary) over(
partition by department
order by salary desc
  )as avg_salary 
  from employee;

  select *,
  row_number() over(
  partition by department 
  order by salary desc
  )as rnk
   from employee;

   select * ,
   rank() over (
   partition by department 
   order by salary desc
   )as salary_rnk
       from employee;
   
    select * ,
   dense_rank() over (
   partition by department 
   order by salary desc
   )as salary_rnk
       from employee;


   


















































  