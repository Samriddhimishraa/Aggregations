use world;
select * from country;
select * from city;
select * from countrylanguage;

#Question 1 : Count how many cities are there in each country?

select c.name as Country, count(ci.countrycode) as No_of_Cities
from country c
inner join city ci
on c.code = ci.countrycode
group by Country;

#Question 2 : Display all continents having more than 30 countries.

select continent, count(name) as No_of_Countries
from country
group by continent
having count(name) >30;

#Question 3 : List regions whose total population exceeds 200 million.

select region, sum(population) as Total_population
from country
group by region
having Total_population > 200000000;

#Question 4 : Find the top 5 continents by average GNP per country.

select continent, avg(gnp) as Average_GNP
from country
group by continent
order by Average_GNP DESC
limit 5;

#Question 5 : Find the total number of official languages spoken in each continent.

select c.continent, count(cl.language) as Official_Languages
from country c
inner join countrylanguage cl
on c.code = cl.countrycode
where cl.isofficial = 'T'
group by c.continent;

#Question 6 : Find the maximum and minimum GNP for each continent.

select Continent, max(GNP) as Max_GNP, min(GNP) as Min_GNP
from country
group by Continent;

#Question 7 : Find the country with the highest average city population.

select c.name as Country, avg(ci.population) as Avg_City_Pop
from country c
inner join city ci
on c.code=ci.countrycode
group by c.name
order by Avg_City_Pop DESC
limit 1;

#Question 8 : List continents where the average city population is greater than 200,000.

select c.continent, avg(ci.population) as Avg_City_Pop
from country c
inner join city ci 
on c.code=ci.countrycode
group by c.continent
having avg(ci.population) > 200000;

#Question 9 : Find the total population and average life expectancy for each continent, ordered by average life expectancy descending.

select continent, avg(lifeexpectancy) as Avg_Life_Exp, sum(population) as Total_Population
from country 
group by continent
order by avg(lifeexpectancy) desc;

#Question 10 : Find the top 3 continents with the highest average life expectancy, but only include those where the total population is over 200 million.

select continent, avg(lifeexpectancy) as Avg_Life_Exp
from country 
group by continent
having sum(population) > 200000000
order by avg(lifeexpectancy) DESC
limit 3;






















































































































































































































































































