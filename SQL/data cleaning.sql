-- data cleaning
 
-- removing duplicate

select * 
from company_data;

create table first_project
like company_data;

insert into first_project
select *
from company_data;

 select * 
, 
row_number() over(
partition by company,location, industry,  total_laid_off, percentage_laid_off, 'date', stage, country, funds_raised_millions) as row_num
from first_project;


with duplicate_cte as  
(
select *, 
row_number() over (partition by company,location, industry,  total_laid_off,
 percentage_laid_off, 'date', stage, country, funds_raised_millions) as row_num
from first_project
)
select *
from duplicate_cte
where row_num>1;   



CREATE TABLE `first_project2` (
  `company` varchar(100) DEFAULT NULL,
  `location` varchar(100) DEFAULT NULL,
  `industry` varchar(100) DEFAULT NULL,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` decimal(5,2) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `stage` varchar(50) DEFAULT NULL,
  `country` varchar(100) DEFAULT NULL,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


select *
from first_project2;

insert into first_project2
select *, 
row_number() over (partition by company,location, industry,  total_laid_off,
 percentage_laid_off, 'date', stage, country, funds_raised_millions) as row_num
from first_project;


delete
from first_project2
where row_num > 1;



select *
from first_project2;




-- standardizing data
 
 select company, trim(company)
 from first_project2;
 
update first_project2
 set company = trim(company);
 
 
 select distinct industry
 from first_project2;
 
  select distinct industry
 from first_project2
 order by 1;
 
 
 select *
 from first_project2
 where industry like 're%' 
 ;
 
 update first_project2 
 set industry = 'Real market'
 where industry like 're%' 
 ;
 
 
 select distinct(industry)
 from first_project2 
 order by 1
 ;
 
 select country
 from first_project2
 order by 1
 ;
 
 
 select *
 from first_project2
 ;
 
-- null values or blank values 
 
 select *
 from first_project2
 where percentage_laid_off is null or ' '
 ;
 
 
 update first_project2
 set percentage_laid_off = 0.00
 where percentage_laid_off is null or ' '
 ;
 
  select *
 from first_project2;
 
 -- removing a column 
 
 alter table first_project2
 drop column row_num;