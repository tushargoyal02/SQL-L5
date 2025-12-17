
-- select => data retrive/access
-- query => multiple line and in case sesnsitive
-- where ( filter)  and or between in like
-- between , in, like (%, _)

-- functions 
/*
set of statement 
functions

code reusuable

Scaler function -> row by row ( result for each row)
Multi line functions -> multiple line pr apply and give 1 output


scaler can apply : date, int, float, string


*/

-- string functions
-- case conversion
use world;
select name, continent, upper(name), lower(name) from country;

select name, continent, concat(continent,'-', code,'-','regex' ) from country;

-- concat with a seperater
select name, continent, concat_ws('-',continent, code, 'regex' ) from country;

-- substr. ( substring ) => character extract based on the position
select name, substr(name,1),substr(name,2,5) from country;


select name, substr(name,1),substr(name,-5,3) from country;


select name, continent from country
where name like 'Alg%';

select name, continent, substr(name,1,3) from country
where substr(name,1,3)='Alg';

-- instr => search position of character
select name, instr(name, 'e') from country;

-- length ( byte use hua)

-- to get total character
select char_length('象yash');

select name, char_length(name) from country;

-- trim ( extra white space yh fir character ko remove krna)
-- ltrim , rtrim


select  char_length('      yash.      ') ;

select rtrim('      yaggshgggggg      ');

select trim( both 'g' from '      yaggshgggggg');

select name, trim( both 'A' from name) from country;

-- lpad and rpadv - to create data of fixed characters
select name, population, lpad(population, 9, '0') from country;






-- concat
-- functions string functions

select name, code, concat(name,'-', code,'-','regex') from country;

select name, code, concat_ws('-', name,code,'regex') from country;

select name, substr(name,2),substr(name,2,4) from country;


select name, substr(name,2),substr(name,-4,2) from country;

select name, continent, substr(name,1,1), substr(continent,1,1) 
from country  where substr(name,1,1)= substr(continent,1,1);


select name, instr(name,'e') from country;

select name, char_length(name) from country;


select  char_length('     tushar   ');

select trim( both 'z' from '     tuszz harzzzzz') ;

select name, trim( both 'A' from name) from country; 



select name, trim( both 'a' from trim( both 'A' from name) ) from country; 

-- lpad and rpad
-- when we want to define a column with fixed size
select name, population, lpad(population,9,0) from country;

select name,replace(name,'a','') from country;



--  numeric functions, dates
use world;
select lifeexpectancy, round(lifeexpectancy) from country;

select 83.62, round(83.687, 2);

select (456.23) , round(476, -3);


select 456.67, round(456.68,1), truncate(456.67,1), mod(43.6,3);


select pow(2,3), ceil(3.0000008), floor( 3.999999);


-- date
-- inbuilt date yh data and time print krna

select now(), curdate(), current_timestamp(), current_time();

select * from city;
-- add date
select now(), adddate( now() ,2), adddate(now(), interval -3 month);

select now(), subdate( now(), 2), year( now() );

select now(), extract( WEEK from now() );

select now(), date_format( now() , 'Month is %M & year is %w');



select distinct( continent) from country;

select count(continent), count( distinct(continent) ) from country;




--  456.23
--  hundread place tenth place one place



-- numeric and date function
use world;
select lifeexpectancy, round(lifeexpectancy) from country;


select 30.68, round(30.641,2);
--  456.12
--  6 -> one place, 5 10 place, 4 => 100 place
--   6 => nearest 10.  => 0 yh fir 10
-- 76
-- 0 yh 100
-- 176 200 yh 0
-- 176 

-- round => round of to nearest 10th place, nearest 10000

select 6.0012, round( 463.0172, 2);


select 456.68, round(3653.68,-3);

-- round, truncate yh fir last ceil
select 456.68, round(3653.68,1), truncate( 3653.68,1);

select mod(10,3), ceil(4.00000001), floor(4.99999), pow(2,4);


-- date functions ( now () <= current date and time
select now(), current_timestamp(), current_date(), current_time();

-- add date function =>. by default date add, ( month, year, time)
select now(),  adddate( now(), 2 ), adddate( now(), interval 2 hour);

select now(), year(now() );

-- extract ( year / month / hour/ minute/ week
select now(), extract( week from now() );

-- date_format => extract but with a string ( message )
select now(), extract( year from now()) , date_format( now(), 'year is %Y');


-- functions ( date, string, number)
-- aggregate functions ( to perform the calculation on set of rows) ( multi line functions)

-- count
use world;

select * from country;
select count(indepyear) from country;

select count(*), count(indepyear) from country;

select distinct continent, region from country;

select distinct continent, region from country;

select count( population ), sum(population), avg(population) from country;


select * from country;

select count(governmentform) , count( distinct governmentform), sum(governmentform)
 from country where continent='Asia';

select count(name), sum(population),
count( distinct indepyear ) from country where continent='Africa';

select count(name), avg(surfacearea), sum(population) from country
where indepyear > 1947 and  indepyear < 1998;


select count(name), count( distinct continent),
avg(population), sum(capital) from country where name like 'A%' or name like 'D%';


select * from country;

select count(name) from country where continent='Asia';

select count(name) from country where continent='Africa';

select count(name) from country where continent='Europe';

select continent, count(*) from country group by continent;


select indepyear, count(*) from country group by indepyear;

select * from city;

select continent, count( name), sum(population) , avg(population),
max(population), min(population), max(indepyear), min(indepyear)
from country group by continent;

select countrycode, count(*) , count( district) , count( distinct district), 
sum(population) from city group by countrycode;



-- ------- 
-- aggregate function ( multi line functions) => will give you some result
-- distinct
-- distinct( continent )
select distinct continent from country;

select distinct continent , region from country;


-- aggregate => to apply some calculaion over set of rows
-- count( col) => only data present will be counted
select count(indepyear) from country;
select count(*) from country;


select count(population), sum(population), avg(population), 
max(population), min(population) from country;

select count(continent), count( distinct continent) from country;


select count(indepyear), count(*) from country where continent='Asia';


select count(name), count( distinct region), sum(population),
sum(capital) from country where name like 
'A%' or name like 'D%';


use world;
select * from country;
-- asia ( total country)
select count(name) from country where continent='Asia';

select count(name) from country where continent='Africa';


-- group by
use world;

select region, count(name), count(continent) from country group by region;

select region , avg( population) from country group by region;

-- count cities which have a population of more than 1 lakh
-- where ( sabse pehle execute ) => group by => count()
select district, count(name) from city where population>100000 group by district;

select district, count(name) as TotalCity from city group by district;

select * from country;





select count(name) from country where continent='Asia' and indepyear>1950;

-- get total country which got indepdence after 1950 in each continent
select continent, count(name) from country where indepyear>1950 group by continent;

-- having to filter data based on aggregate column like sum, count, max
select continent, sum(population) from country  group by continent
having sum(population)>30401150;

select continent, sum(population) from country where lifeexpectancy>35.0 group by continent;

select governmentForm, count(name) as totalcountry from country 
group by governmentform
	having totalcountry>30;
    
select governmentForm, count(name), sum(population) from country 
where capital>30
group by governmentform
	having sum(population)>300000;
    
select continent,region, count(name) from country group by continent,region;



-- 
select count(name) from country where continent='Asia' and indepyear>1950;

select continent, count(name) from country where indepyear>1950
 group by continent;

select continent, count(name) from country 
 group by continent having count(name)>30;
 
 select continent, sum(population) from country group by continent
 having sum(population)>30401150;
 
 select indepyear, count(name) from country where indepyear>1930 group by indepyear
 having count(name)>2;

select * from country;

select governmentform, count(name)
from country group by governmentform having count(name)>20;

select governmentform, count(name)
from country where capital>30 group by governmentform ;


select continent, count(name), sum(population), count(region)
from country where lifeexpectancy>38 group by continent 
having sum(population)>30;



select population, replace(population,0,''), population - replace(population,0,'') from country;

select count(name), count(region), avg(lifeexpectancy), sum(population)
from country where indepyear> 1947 and indepyear<1998;