create database SQL_Project_2;
use SQL_Project_2;
select count(*) from ai_jobs;
describe ai_jobs;

select count(*) as missing_salaries
from ai_jobs
where salary_min_usd is null
or
salary_max_usd is null;

select min(salary_min_usd) as min_salary,
max(salary_max_usd) as max_salary
from ai_jobs;

select 
count(distinct country) as countries,
count(distinct industry) as industries 
from ai_jobs;

/*year wise job growth*/
select posted_year, count(*) as total_jobs
from ai_jobs
group by posted_year
order by posted_year;

/*country-wise hiring distribution*/
select country, count(*) as total_jobs
from ai_jobs
group by country
order by total_jobs desc;

/*top 10 cities hiring*/
select city, country, count(*) as total_jobs
from ai_jobs
group by city, country
order by total_jobs desc
limit 10;

/*top 10 most demanding job roles*/
select job_title, count(*) as total_jobs
from ai_jobs
group by job_title
order by total_jobs desc
limit 10;

/*average salary of different job roles*/
select job_title,
round(avg((salary_min_usd+salary_max_usd)/2),2) as average_salary
from ai_jobs
group by job_title
order by average_salary desc;

/*trend of salary over the years*/
select posted_year, 
round(avg((salary_min_usd+salary_max_usd)/2),2) as average_salary
from ai_jobs
group by posted_year
order by average_salary desc;

/*the demand of experience level*/
select experience_level, count(*) as total_jobs
from ai_jobs
group by experience_level
order by total_jobs desc;

/*salary based on experience level*/
select experience_level, 
round(avg((salary_min_usd+salary_max_usd)/2),2) as average_salary
from ai_jobs
group by experience_level
order by average_salary desc;

/*remote, hybrid and onsite jobs*/
select remote_type, count(*) as total_jobs
from ai_jobs
group by remote_type
order by total_jobs desc;

/*hiring based on industries*/
select industry, count(*) as total_jobs
from ai_jobs
group by industry
order by total_jobs desc;

/*country wise top 3 job roles*/
with role_counts as(
select country, job_title, count(*) as total_jobs
from ai_jobs
group by country, job_title
),
ranked as(
select *,
rank() over(
partition by country 
order by total_jobs desc
) as rnk
from role_counts
)
select country, job_title, total_jobs
from ranked
where rnk <=3
order by country, total_jobs desc;

/*countries pay the most*/
select country, 
round(avg((salary_min_usd+salary_max_usd)/2),2) as average_salary
from ai_jobs
group by country
order by average_salary desc;

/*trend of hiring of industry with time*/
select posted_year, industry, count(*) as total_jobs
from ai_jobs
group by posted_year, industry
order by total_jobs desc;

/*assessing the salary of entry level*/
select country,
round(avg((salary_min_usd+salary_max_usd)/2),2) as average_salary
from ai_jobs
where experience_level= 'entry'
group by country
order by average_salary desc;

/*assessing the salary of senior level*/
select country,
round(avg((salary_min_usd+salary_max_usd)/2),2) as average_salary
from ai_jobs
where experience_level= 'senior'
group by country
order by average_salary desc;

/*share of recruiting by the type of employment*/
select employment_type, count(*) as total_jobs
from ai_jobs
group by employment_type;

/*top paying jobs of each country*/
with salary_rank as(
select country, job_title, 
round(avg((salary_min_usd+salary_max_usd)/2),2) as average_salary,
rank() over(
partition by country
order by round(avg((salary_min_usd+salary_max_usd)/2),2) desc) as rnk
from ai_jobs
group by country, job_title
)
select country, job_title, average_salary
from salary_rank
where rnk=1;

/*----------------------------------------------------------End--------------------------------------------------------------------------------------------------------------*/



