/*====================================================
  NETFLIX SQL ANALYTICS PROJECT
  Purpose: Explore Netflix content using SQL
  Database: SQLite
  Main Table: netflix_titles_clean
====================================================*/


/*====================================================
  SECTION 1: DATA CLEANING
====================================================*/


/*====================================================
  SECTION 2: MOVIES VS TV SHOWS
====================================================*/
-- Business Question:
-- What is the distribution of Movies and TV Shows on Netflix?

SELECT
    type,
    COUNT(*) AS total_titles
FROM netflix_titles_clean
GROUP BY type;

/*====================================================
  SECTION 3: MOST COMMON GENRES
  -- Business Question:
-- What are the most common genres in Netflix's catalogue?

-- Split the comma-separated genre values into individual rows
WITH RECURSIVE genre_split(show_id, genre, remaining) AS (

    SELECT
        show_id,
        '',
        listed_in || ','
    FROM netflix_titles_clean
    WHERE listed_in IS NOT NULL
      AND TRIM(listed_in) <> ''

    UNION ALL

    SELECT
        show_id,
        TRIM(SUBSTR(remaining, 1, INSTR(remaining, ',') - 1)),
        SUBSTR(remaining, INSTR(remaining, ',') + 1)
    FROM genre_split
    WHERE remaining <> ''
)

-- Count titles associated with each genre
SELECT
    genre,
    COUNT(DISTINCT show_id) AS total_titles
FROM genre_split
WHERE genre <> ''
GROUP BY genre
ORDER BY total_titles DESC
LIMIT 10;
====================================================*/


/*====================================================
  SECTION 4: RELEASE YEAR ANALYSIS
====================================================*/

-- Business Question:
-- How has Netflix content distribution changed across release years?


-- Analysis 3.1: Top 10 Release Years

SELECT
    release_year,
    COUNT(*) AS total_titles
FROM netflix_titles_clean
GROUP BY release_year
ORDER BY total_titles DESC
LIMIT 10;


-- Analysis 3.2: Number of Movies and TV Shows by Release Year

SELECT
    release_year,
    type,
    COUNT(*) AS total_titles
FROM netflix_titles_clean
GROUP BY release_year, type
ORDER BY release_year, type;


-- Analysis 3.3: Percentage Distribution by Release Year and Type

SELECT
    release_year,
    type,
    COUNT(*) AS total_titles,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (PARTITION BY release_year),
        2
    ) AS percentage
FROM netflix_titles_clean
GROUP BY release_year, type
ORDER BY release_year, type;


-- ANALYSIS 3: KEY FINDINGS
-- 1. 2018 had the highest number of titles (1,147).
-- 2. Movies dominated most release years.
-- 3. The proportion of TV Shows increased in recent years.
-- 4. In 2021, TV Shows accounted for 53.21%, exceeding Movies at 46.79%.
-- 5. The dataset suggests a shift towards greater TV Show representation
--    in recent release years.
/*====================================================
  SECTION 5: CONTENT RATINGS
====================================================*/
-- Business Question:
-- Which audience ratings are most common, and how do they differ
-- between Movies and TV Shows?


-- Analysis 4.1: Overall Content Rating Distribution

SELECT
    rating,
    COUNT(*) AS total_titles
FROM netflix_titles_clean
WHERE rating IS NOT NULL
GROUP BY rating
ORDER BY total_titles DESC;


-- Analysis 4.2: Content Ratings by Type

SELECT
    type,
    rating,
    COUNT(*) AS total_titles
FROM netflix_titles_clean
WHERE rating IS NOT NULL
GROUP BY type, rating
ORDER BY type, total_titles DESC;


-- Analysis 4.3: Percentage Distribution of Ratings by Type

SELECT
    type,
    rating,
    COUNT(*) AS total_titles,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (PARTITION BY type),
        2
    ) AS percentage
FROM netflix_titles_clean
WHERE rating IS NOT NULL
GROUP BY type, rating
ORDER BY type, percentage DESC;


-- ANALYSIS 4: KEY FINDINGS
-- 1. TV-MA is the most common rating, followed by TV-14.
-- 2. TV-MA represents 33.66% of Movies and 42.82% of TV Shows.
-- 3. TV Shows have higher proportions of TV-Y7 and TV-Y content.
-- 4. Movies have a higher proportion of R-rated content.
-- 5. Both content types have a strong representation of mature-audience ratings.

/*====================================================
  SECTION 6: TOP PRODUCING COUNTRIES
====================================================*/
-- Business Question:
-- Which countries contribute the most titles to Netflix's catalogue?


-- Analysis 5.1: Top Countries Before Splitting

SELECT
    country,
    COUNT(*) AS total_titles
FROM netflix_titles_clean
WHERE country IS NOT NULL
  AND TRIM(country) <> ''
GROUP BY country
ORDER BY total_titles DESC
LIMIT 10;


-- Analysis 5.2: Top 10 Countries After Splitting

WITH RECURSIVE country_split(show_id, country, remaining) AS (

    SELECT
        show_id,
        '',
        country || ','
    FROM netflix_titles_clean
    WHERE country IS NOT NULL
      AND TRIM(country) <> ''

    UNION ALL

    SELECT
        show_id,
        TRIM(SUBSTR(remaining, 1, INSTR(remaining, ',') - 1)),
        SUBSTR(remaining, INSTR(remaining, ',') + 1)
    FROM country_split
    WHERE remaining <> ''
)

SELECT
    country,
    COUNT(DISTINCT show_id) AS total_titles
FROM country_split
WHERE country <> ''
GROUP BY country
ORDER BY total_titles DESC
LIMIT 10;


-- Analysis 5.3: Countries by Movies and TV Shows

WITH RECURSIVE country_split(show_id, type, country, remaining) AS (

    SELECT
        show_id,
        type,
        '',
        country || ','
    FROM netflix_titles_clean
    WHERE country IS NOT NULL
      AND TRIM(country) <> ''

    UNION ALL

    SELECT
        show_id,
        type,
        TRIM(SUBSTR(remaining, 1, INSTR(remaining, ',') - 1)),
        SUBSTR(remaining, INSTR(remaining, ',') + 1)
    FROM country_split
    WHERE remaining <> ''
)

SELECT
    country,
    type,
    COUNT(DISTINCT show_id) AS total_titles
FROM country_split
WHERE country <> ''
GROUP BY country, type
ORDER BY total_titles DESC;


-- Analysis 5.4: Percentage Distribution by Country and Type

WITH RECURSIVE country_split(show_id, type, country, remaining) AS (

    SELECT
        show_id,
        type,
        '',
        country || ','
    FROM netflix_titles_clean
    WHERE country IS NOT NULL
      AND TRIM(country) <> ''

    UNION ALL

    SELECT
        show_id,
        type,
        TRIM(SUBSTR(remaining, 1, INSTR(remaining, ',') - 1)),
        SUBSTR(remaining, INSTR(remaining, ',') + 1)
    FROM country_split
    WHERE remaining <> ''
),

country_counts AS (
    SELECT
        country,
        type,
        COUNT(DISTINCT show_id) AS total_titles
    FROM country_split
    WHERE country <> ''
    GROUP BY country, type
)

SELECT
    country,
    type,
    total_titles,
    ROUND(
        total_titles * 100.0 /
        SUM(total_titles) OVER (PARTITION BY country),
        2
    ) AS percentage
FROM country_counts
ORDER BY country, percentage DESC;


-- ANALYSIS 5: KEY FINDINGS
-- 1. The United States leads with 3,690 titles.
-- 2. India and the United Kingdom rank second and third.
-- 3. Most leading countries contribute more Movies than TV Shows.
-- 4. Japan, South Korea and Taiwan have stronger TV Show representation.
-- 5. The United States contributes substantially to both content types.
-- 6. Some titles have multiple producing countries, so country totals overlap.

/*====================================================
  SECTION 7: CONTENT DURATION
====================================================*/
-- Business Question:
-- How long are Netflix Movies, and how many seasons do TV Shows have?


-- Analysis 6.1: Most Common Movie Durations

SELECT
    duration,
    COUNT(*) AS total_movies
FROM netflix_titles_clean
WHERE type = 'Movie'
GROUP BY duration
ORDER BY total_movies DESC
LIMIT 10;


-- Analysis 6.2: Average Movie Duration

SELECT
    ROUND(
        AVG(CAST(REPLACE(duration, ' min', '') AS INTEGER)),
        2
    ) AS average_movie_duration
FROM netflix_titles_clean
WHERE type = 'Movie'
  AND duration LIKE '%min';


-- Analysis 6.3: Distribution of TV Show Seasons

SELECT
    duration,
    COUNT(*) AS total_shows
FROM netflix_titles_clean
WHERE type = 'TV Show'
GROUP BY duration
ORDER BY total_shows DESC;


-- Analysis 6.4: Average Number of TV Show Seasons

SELECT
    ROUND(
        AVG(
            CAST(
                REPLACE(
                    REPLACE(duration, ' Seasons', ''),
                    ' Season', ''
                ) AS INTEGER
            )
        ),
        2
    ) AS average_seasons
FROM netflix_titles_clean
WHERE type = 'TV Show'
  AND duration IS NOT NULL;


-- ANALYSIS 6: KEY FINDINGS
-- 1. The most common movie duration is 90 minutes.
-- 2. The average movie duration is approximately 99.56 minutes.
-- 3. Most TV Shows have only one season (1,793 shows).
-- 4. Very few TV Shows have 10 or more seasons.
-- 5. The average number of seasons per TV Show is 1.76.
-- 6. The catalogue is dominated by movies of around 100 minutes
--    and TV Shows with relatively few seasons.

/*====================================================
  SECTION 8: DIRECTORS AND CAST
  -- Business Question:
-- Who are the most frequently featured directors and cast members?


-- Analysis 7.1: Top 10 Directors

WITH RECURSIVE director_split(show_id, director, remaining) AS (

    SELECT
        show_id,
        '',
        director || ','
    FROM netflix_titles_clean
    WHERE director IS NOT NULL
      AND TRIM(director) <> ''

    UNION ALL

    SELECT
        show_id,
        TRIM(SUBSTR(remaining, 1, INSTR(remaining, ',') - 1)),
        SUBSTR(remaining, INSTR(remaining, ',') + 1)
    FROM director_split
    WHERE remaining <> ''
)

SELECT
    director,
    COUNT(DISTINCT show_id) AS total_titles
FROM director_split
WHERE director <> ''
GROUP BY director
ORDER BY total_titles DESC
LIMIT 10;


-- Analysis 7.2: Top 10 Cast Members

WITH RECURSIVE cast_split(show_id, actor, remaining) AS (

    SELECT
        show_id,
        '',
        "cast" || ','
    FROM netflix_titles_clean
    WHERE "cast" IS NOT NULL
      AND TRIM("cast") <> ''

    UNION ALL

    SELECT
        show_id,
        TRIM(SUBSTR(remaining, 1, INSTR(remaining, ',') - 1)),
        SUBSTR(remaining, INSTR(remaining, ',') + 1)
    FROM cast_split
    WHERE remaining <> ''
)

SELECT
    actor,
    COUNT(DISTINCT show_id) AS total_titles
FROM cast_split
WHERE actor <> ''
GROUP BY actor
ORDER BY total_titles DESC
LIMIT 10;


-- ANALYSIS 7: KEY FINDINGS
-- 1. Rajiv Chilaka leads the directors list with 22 titles.
-- 2. Jan Suter and Raúl Campos rank second and third.
-- 3. Anupam Kher leads the cast list with 43 titles.
-- 4. Shah Rukh Khan ranks second with 35 titles.
-- 5. Indian actors feature prominently among the top cast members.
-- 6. Multiple directors and cast members were separated before counting.
====================================================*/


/*====================================================
  SECTION 9: CONTENT ADDITION TRENDS
  -- Business Question:
-- How has Netflix's catalogue grown over time based on titles added?


-- Analysis 8.1: Number of Titles Added Each Year

SELECT
    SUBSTR(date_added, -4) AS year_added,
    COUNT(*) AS total_titles
FROM netflix_titles_clean
WHERE date_added IS NOT NULL
  AND TRIM(date_added) <> ''
GROUP BY year_added
ORDER BY year_added;


-- Analysis 8.2: Movies vs TV Shows Added Each Year

SELECT
    SUBSTR(date_added, -4) AS year_added,
    type,
    COUNT(*) AS total_titles
FROM netflix_titles_clean
WHERE date_added IS NOT NULL
  AND TRIM(date_added) <> ''
GROUP BY year_added, type
ORDER BY year_added, type;


-- Analysis 8.3: Percentage of Movies and TV Shows Added Each Year

SELECT
    SUBSTR(date_added, -4) AS year_added,
    type,
    COUNT(*) AS total_titles,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (
            PARTITION BY SUBSTR(date_added, -4)
        ),
        2
    ) AS percentage
FROM netflix_titles_clean
WHERE date_added IS NOT NULL
  AND TRIM(date_added) <> ''
GROUP BY year_added, type
ORDER BY year_added, type;


-- ANALYSIS 8: KEY FINDINGS
-- 1. Netflix content additions increased significantly from 2015.
-- 2. 2019 recorded the highest number of additions, with 2,016 titles.
-- 3. Content additions declined after 2019.
-- 4. Movies accounted for more additions than TV Shows in every year
--    where both content types were present.
-- 5. Movie additions peaked in 2019 at 1,424 titles.
-- 6. TV Show additions peaked in 2020 at 595 titles.
-- 7. TV Shows represented a growing share of additions in 2020 and 2021.
====================================================*/

