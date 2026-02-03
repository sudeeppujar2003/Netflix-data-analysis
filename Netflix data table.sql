create database movies;
use movies;
select * from movie;
#how many types of languages are in this netflix data
select language from movie;
# total number of movies 
select count(title) from movie as number_of_movies;
# which movie has a highest imdb rating
select title,imdb_score from movie order by imdb_score
desc limit 1;
# find top 5 movies has a highest rating
select title,imdb_score from movie 
order by imdb_score desc limit 5;
# which year has highest movie  release 
select year,count(*) as total_movies from movie
group by year
order by total_movies desc
limit 1;
#find total number of english movies
select count(*) as total_english_movies from movie
where language='English';
#find highest rated english movie
select title,imdb_score as highest_rated
from movie where language='English'
order by highest_rated desc
limit 1;
# find the highest rated movie for each year
select title,year,imdb_score from (
select year,title,imdb_score,
rank() over(
partition by year
order by imdb_score desc
) as rnk 
from movie
where imdb_score is not null
)t
where rnk=1
order by year;
#rank movies by imdb rating 
select title,imdb_score from(
select title,imdb_score,
rank() over(
order by imdb_score desc) as
rnk from movie 
)t 
where rnk=2;
#find comedy genre
select genre from movie where genre='comedy';
# find the 5 comedy movies
select title,genre from movie 
where genre='comedy'
order by genre desc
limit 5;
#find the top rated comedy movie
select title,genre,imdb_score from(
select title,genre,imdb_score,
rank() over(
partition by genre
order by imdb_score desc
) as rnk
from movie 
where genre='comedy')t
where rnk=1;
# which movie has highest run time
select title,runtime from movie
order by runtime desc
limit 1;
 



 


