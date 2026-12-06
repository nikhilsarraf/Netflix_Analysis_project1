CREATE TABLE netflix
(
    show_id      VARCHAR(5),
    type         VARCHAR(10),
    title        VARCHAR(250),
    director     VARCHAR(550),
    casts        VARCHAR(1050),
    country      VARCHAR(550),
    date_added   VARCHAR(55),
    release_year INT,
    rating       VARCHAR(15),
    duration     VARCHAR(15),
    listed_in    VARCHAR(250),
    description  VARCHAR(550)
);

SELECT * FROM netflix;



SELECT COUNT(*) AS total
FROM netflix;

--question number 1

SELECT
    COUNT(*) FILTER (WHERE type = 'Movie') AS total_movies,
    COUNT(*) FILTER (WHERE type = 'TV Show') AS total_tv_shows
FROM netflix;

SELECT type, COUNT(*) AS total
FROM netflix
GROUP BY type;

--question number 2

SELECT *  FROM netflix
WHERE type = 'Movie' AND release_year = 2020;

SELECT COUNT(*) AS total_movies
FROM netflix
WHERE type = 'Movie'
AND release_year = 2020;

--question number 3

SELECT country, COUNT(*) AS total_content
FROM netflix
WHERE country IS NOT NULL
GROUP BY country
ORDER BY total_content DESC 
limit 5;

--question number 4

SELECT type, rating, COUNT(*) AS total
FROM netflix
WHERE rating IS NOT NULL
GROUP BY type, rating
ORDER BY type, total DESC;

--question number 5

SELECT TRIM(country_name) AS country,
       COUNT(*) AS total_content
FROM netflix,
UNNEST(STRING_TO_ARRAY(country, ',')) AS country_name
WHERE country IS NOT NULL
GROUP BY TRIM(country_name)
ORDER BY total_content DESC
LIMIT 5;

select
unnest(string_to_array(country, ',')) as new_country, 
count(show_id) as total_content
from netflix group by new_country 
order by total_content desc 
limit 5;

--question number 6

SELECT title, duration
FROM netflix
WHERE type = 'Movie'
AND duration IS NOT NULL
ORDER BY CAST(REPLACE(duration, ' min', '') AS INTEGER) DESC
LIMIT 1;

