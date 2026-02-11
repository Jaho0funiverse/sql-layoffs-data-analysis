-- exploratory data analysis

select *
from first_project2
;

select max(total_laid_off), max(percentage_laid_off)
from first_project2
;

select *
from first_project2
where total_laid_off > 100 and percentage_laid_off > 0.00
order by funds_raised_millions desc
;

select company, sum(total_laid_off)
from first_project2
group by company 
order by 2 desc
;



select min(`date`), max(`date`)
from first_project2;

select industry, sum(total_laid_off)
from first_project2
group by industry 
order by 2 desc
;

select country, sum(total_laid_off)
from first_project2
group by country  
order by 2 desc
;

select company, industry, country, stage , sum(total_laid_off)
from first_project2
group by company, industry, country, stage
order by 5 desc
;

select `date`
from first_project2
; 

select substring(`date`,9,2) as 'MONTH', sum(total_laid_off)
from first_project2
group by substring(`date`,9,2)
order by 1 desc

;

with Rolling_total as
(
Select substring(`date`,6,5) as me , sum(total_laid_off) as MY_total
from first_project2
group by substring(`date`,6,5)
order by 1 asc

)
select  me, MY_total,
 sum(MY_total) over(order by me ) as rolling_total
from  Rolling_total 
;


with company_year (company, years, total_laid_off) as 
(
select company, year(`date`), sum(total_laid_off) as total
from first_project2
group by company, year(`date`)
)
select * , dense_rank() over(partition by years order by total_laid_off desc) as Ranking
from company_year
order by Ranking
;



