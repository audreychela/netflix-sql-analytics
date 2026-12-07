# Netflix SQL Analytics

## 1. Project Overview

This project explores Netflix's Movies and TV Shows catalogue using SQL and Python. The aim is to identify patterns in content distribution, genres, release years, ratings, production countries, content duration, directors, cast members and yearly content additions.

SQL was used for database management, data cleaning and analysis, while Python was used for further data preparation and visualisation.

## 2. Project Objectives

- Compare the distribution of Movies and TV Shows.
- Identify the most common content genres.
- Analyse content release patterns over the years.
- Explore the distribution of content ratings.
- Identify countries with the highest representation.
- Examine movie runtimes and TV Show seasons.
- Identify the most frequently appearing directors and cast members.
- Analyse yearly Netflix content additions.

## 3. Tools and Technologies

| Tool | Purpose |
|---|---|
| SQLite | Database management and SQL analysis |
| SQLiteStudio | Database import and query execution |
| Python | Data analysis and visualisation |
| Pandas | Data manipulation |
| Matplotlib | Data visualisation |
| Seaborn | Statistical visualisation |
| VS Code | Development environment |
| Jupyter Notebook | Python analysis and visualisation |

## 4. Dataset Description

The project uses the Netflix Movies and TV Shows dataset.

After cleaning, the dataset contains **8,807 records and 12 columns**.

Key columns include:

- `show_id`: Unique identifier for each title.
- `type`: Movie or TV Show.
- `title`: Name of the content.
- `director`: Director information.
- `cast`: Cast members.
- `country`: Country or countries associated with the title.
- `date_added`: Date the title was added to Netflix.
- `release_year`: Original release year.
- `rating`: Content rating.
- `duration`: Movie runtime or number of TV Show seasons.
- `listed_in`: Content genres and categories.
- `description`: Short content description.

## 5. Project Methodology

The project followed these stages:

1. **Data Import:** Imported the original CSV dataset into an SQLite database.
2. **Data Cleaning:** Removed duplicate records, corrected inconsistencies and handled missing values.
3. **SQL Analysis:** Used SQL queries, aggregations, grouping and common table expressions to investigate the dataset.
4. **Python Data Preparation:** Connected Python to the SQLite database and prepared the cleaned data using Pandas.
5. **Data Visualisation:** Created charts using Matplotlib and Seaborn.
6. **Insight Generation:** Interpreted the results to identify patterns and trends in Netflix's catalogue.

## 6. SQL Analysis

The analysis covered eight main areas:

1. Movies vs TV Shows
2. Most Common Genres
3. Release Year Analysis
4. Content Ratings
5. Top Producing Countries
6. Content Duration
7. Directors and Cast
8. Content Addition Trends

## 7. Key Findings

- **Content Type:** Movies represent approximately 69.6% of the catalogue, while TV Shows account for 30.4%.
- **Genres:** International Movies and Dramas are the most common genres.
- **Release Years:** 2018 recorded the highest number of titles by original release year.
- **Content Ratings:** TV-MA and TV-14 are the most common ratings.
- **Production Countries:** The United States has the highest representation, followed by India and the United Kingdom.
- **Movie Duration:** The average movie runtime is approximately 99.56 minutes.
- **TV Show Seasons:** Most TV Shows have one season, with an average of approximately 1.76 seasons.
- **Directors:** Rajiv Chilaka has the highest number of director credits, with 22 titles.
- **Cast:** Anupam Kher has the highest number of cast appearances, with 43 titles.
- **Content Additions:** 2019 recorded the highest number of Netflix additions in the dataset, with 1,999 titles.

## 8. Visualisations

Python visualisations were created to communicate the findings across the eight analytical areas.

The visualisations include:
- Content type distribution.
- Most common genres.
- Release year distribution.
- Content ratings distribution.
- Top producing countries.
- Movie duration distribution.
- TV Show seasons distribution.
- Top directors and cast members.
- Netflix content addition trends.

## 9. Project Structure

```text
Netflix_SQL_Analytics/
│
├── data/
├── sql/
│   └── netflix_analysis.sql
│
├── notebooks/
│   └── netflix_sql_visualizations.ipynb
│
├── visualizations/
│
├── netflix_analytics.db
└── README.md
```

## 10. Conclusion

This project demonstrates how SQL and Python can be combined to explore a real-world dataset, uncover meaningful patterns and communicate findings through visualisations.

It provided practical experience in database management, SQL querying, data cleaning, exploratory data analysis and data visualisation.