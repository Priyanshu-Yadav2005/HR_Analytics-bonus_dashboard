create database hr ;
use hr;
select count(*) from hr_employee_data;
select* from hr_employee_data limit 10;
describe hr_employee_data;
SELECT
    SUM(employee_id IS NULL) AS missing_ids,
    SUM(employee_name IS NULL) AS missing_names,
    SUM(department IS NULL) AS missing_departments,
    SUM(monthly_salary_inr IS NULL) AS missing_salaries,
    SUM(performance_rating IS NULL) AS missing_ratings,
    SUM(years_of_service IS NULL) AS missing_years,
      SUM(attendance_pct IS NULL) AS missing_attendance
FROM hr_employee_data;
select employee_id, count(*) as total_records
from hr_employee_data 
group by employee_id
having count(*) >1;

select* from hr_employee_data where performance_rating<=4
or performance_rating >=5;

select* from hr_employee_data where attendance_pct<90
or attendance_pct >100;
select* from hr_employee_data where active_warnings<=0;

select department , count(*) as employee_count
from hr_employee_data
group by department
order by employee_count desc;	

select department, round(avg(monthly_salary_inr),2)as average_salary
from hr_employee_data
group by department
order by average_salary desc;

select 
employee_name, department, performance_rating,attendance_pct
from hr_employee_data
where performance_rating>=4
order by performance_rating desc;

SELECT
    CASE
        WHEN performance_rating >= 4
         AND attendance_pct >= 95
         AND active_warnings = 0
         AND years_of_service >= 1
        THEN 'Eligible'
        ELSE 'Not Eligible'
    END AS bonus_status,
    COUNT(*) AS total_employees
FROM hr_employees
GROUP BY bonus_status;