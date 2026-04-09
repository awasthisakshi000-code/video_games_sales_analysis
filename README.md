# 🎮 Video Games Sales Analysis

![Python](https://img.shields.io/badge/Python-3.x-blue) ![SQL](https://img.shields.io/badge/SQL-MySQL-orange) ![PowerBI](https://img.shields.io/badge/Dashboard-PowerBI-yellow) ![Pandas](https://img.shields.io/badge/Library-Pandas-green) ![Status](https://img.shields.io/badge/Status-Completed-brightgreen)

------------------------------------------------------------------------

## 📌 Project Overview

This project performs a comprehensive end-to-end analysis of the global video game industry using **two datasets** — a game metadata dataset and a sales dataset — covering **16,598 game titles** released between **1980 and 2020.**

The project combines **Python EDA**, **SQL queries**, and an interactive **Power BI dashboard** to uncover insights around game popularity, platform performance, publisher dominance, genre trends, and regional sales distribution.

------------------------------------------------------------------------

## 🎯 Objectives

-   Analyze global and regional video game sales trends over 40 years
-   Identify top performing games, platforms, publishers and genres
-   Understand regional differences in gaming markets
-   Evaluate developer productivity and game ratings
-   Build an interactive Power BI dashboard for business intelligence

------------------------------------------------------------------------

## 📂 Datasets

### Dataset 1 — games.csv (Game Metadata)

| Feature           | Description         |
|-------------------|---------------------|
| Name              | Game title          |
| Team              | Developer studio    |
| Rating            | User rating         |
| Number of Reviews | Total user reviews  |
| Genres            | Game genre          |
| Plays             | Number of plays     |
| Wishlist          | Number of wishlists |
| Backlogs          | Number of backlogs  |
| Year              | Release year        |

**Total Records:** 1,512 **Total Variables:** 14

------------------------------------------------------------------------

### Dataset 2 — vgsales.csv (Sales Data)

| Feature      | Description         |
|--------------|---------------------|
| Name         | Game title          |
| Platform     | Gaming platform     |
| Year         | Release year        |
| Genre        | Game genre          |
| Publisher    | Publishing company  |
| NA Sales     | North America sales |
| EU Sales     | Europe sales        |
| JP Sales     | Japan sales         |
| Other Sales  | Other regions sales |
| Global Sales | Total global sales  |

**Total Records:** 16,598 **Total Variables:** 11

------------------------------------------------------------------------

## 📊 Dashboard Overview

### Video Games Sales & Trends Dashboard

![Dashboard](dashboard/dashboard.png)

### 🔢 Key KPIs

| Metric          | Value  |
|-----------------|--------|
| 🌍 EU Sales     | 2.43K  |
| 🇯🇵 JP Sales     | 1.29K  |
| 🌎 NA Sales     | 4.39K  |
| 🌐 Other Sales  | 797.75 |
| 🎮 Global Sales | 8.92K  |

### 📌 Dashboard Highlights

-   🏢 **Top Publishers** — Electronic Arts leads by a clear margin
-   🎮 **Top 10 Games** — Wii Sports is the highest selling game globally
-   🕹️ **Best Selling Platform** — PS2 dominates with 1.26K sales
-   🌍 **Regional Sales** — NA contributes nearly **49%** of global revenue
-   🎯 **Genre Popularity** — Action is the dominant genre
-   📈 **Sales Trend** — Peak revenue between **2005–2009**, decline post 2010

------------------------------------------------------------------------

## 🐍 Python EDA Analysis

### Libraries Used

-   **Pandas** — Data cleaning & manipulation
-   **SQLAlchemy** — Database connectivity
-   **Jupyter Notebook** — Development environment

### Key EDA Findings

**📊 Descriptive Statistics** - Global sales distribution is **heavily right-skewed** - A small number of blockbuster titles drive the majority of revenue - Median global sales are far below the mean — extreme outliers present

**🎯 Genre Analysis** - **Action** games dominate in volume - Sports and Shooter follow as second and third most popular - Role-Playing and Platform genres show moderate shares

**🔗 Correlation Analysis** - **NA Sales** show the strongest positive correlation with Global Sales - **EU Sales** also show high correlation - **JP Sales** show moderate correlation — global success more influenced by Western markets

**📈 Year-wise Trend** - Rapid growth phase from **1995 to 2008** - Sales peaked around **2008** — nearly 2-3x higher than early 1990s - Post-2010 decline suggests market saturation and digital transition

**🕹️ Platform Analysis** - **PS2** had sustained multi-year dominance - Shorter commercial lifespans observed for other platforms

------------------------------------------------------------------------

## 🗄️ SQL Analysis

### Dataset 1 — games.csv Queries

#### Q1. Top rated games by user reviews

``` sql
SELECT name, rating, number_of_reviews AS review_count 
FROM games
WHERE rating IS NOT NULL
ORDER BY rating DESC
LIMIT 10;
```

------------------------------------------------------------------------

#### Q2. Developers with highest average ratings

``` sql
SELECT team AS developer_team, 
ROUND(AVG(rating), 2) AS avg_rating 
FROM games
GROUP BY team
ORDER BY avg_rating DESC
LIMIT 5;
```

------------------------------------------------------------------------

#### Q3. Most common genres in the dataset

``` sql
SELECT genres, COUNT(*) AS total_games 
FROM games
GROUP BY genres
ORDER BY total_games DESC
LIMIT 10;
```

------------------------------------------------------------------------

#### Q4. Games with highest backlog compared to wishlist

``` sql
SELECT name, backlogs, wishlist, 
(backlogs - wishlist) AS backlog_minus_wishlist 
FROM games
ORDER BY backlog_minus_wishlist
LIMIT 10;
```

------------------------------------------------------------------------

#### Q5. Game release trend across years

``` sql
SELECT COUNT(name), year 
FROM games
GROUP BY year;
```

------------------------------------------------------------------------

#### Q6. Distribution of user ratings

``` sql
SELECT rating, COUNT(rating) 
FROM games
GROUP BY rating
ORDER BY COUNT(rating) DESC;
```

------------------------------------------------------------------------

#### Q7. Top 10 most wishlisted games

``` sql
SELECT name, wishlist 
FROM games
ORDER BY wishlist DESC
LIMIT 10;
```

------------------------------------------------------------------------

#### Q8. Average number of plays per genre

``` sql
SELECT genres, AVG(plays) AS avg_number_of_plays 
FROM games
GROUP BY genres
ORDER BY avg_number_of_plays;
```

------------------------------------------------------------------------

#### Q9. Most productive and impactful developer studios

``` sql
SELECT 
    team AS developer_studio,
    COUNT(*) AS total_games
FROM games
WHERE team IS NOT NULL AND team <> ''
GROUP BY team
ORDER BY total_games DESC
LIMIT 10;
```

------------------------------------------------------------------------

### Dataset 2 — vgsales.csv Queries

#### Q1. Which region generates the most game sales?

``` sql
SELECT 
    ROUND(SUM(na_sales), 2) AS N_America_sales,
    ROUND(SUM(eu_sales), 2) AS Europe_sales,
    ROUND(SUM(jp_sales), 2) AS Japan_sales,
    ROUND(SUM(other_sales), 2) AS other_sales
FROM vgsales;
```

------------------------------------------------------------------------

#### Q2. Best selling platforms

``` sql
SELECT platform, ROUND(SUM(global_sales), 2) AS sales 
FROM vgsales
GROUP BY platform
ORDER BY sales DESC;
```

------------------------------------------------------------------------

#### Q3. Trend of game releases and sales over years

``` sql
SELECT year, COUNT(name) AS no_of_released_games 
FROM vgsales
GROUP BY year
ORDER BY no_of_released_games DESC;
```

------------------------------------------------------------------------

#### Q4. Top publishers by sales

``` sql
SELECT 
    publisher,
    ROUND(SUM(global_sales), 2) AS total_sales
FROM vgsales
WHERE publisher IS NOT NULL AND publisher <> ''
GROUP BY publisher
ORDER BY total_sales DESC;
```

------------------------------------------------------------------------

#### Q5. Top 10 best selling games globally

``` sql
SELECT name, ROUND(SUM(global_sales)) AS global_sale 
FROM vgsales
GROUP BY name
ORDER BY global_sale DESC
LIMIT 10;
```

------------------------------------------------------------------------

#### Q6. Regional sales comparison for specific platforms

``` sql
SELECT platform,
    ROUND(SUM(na_sales)) AS NAmerica_sales,
    ROUND(SUM(eu_sales)) AS Europe_sales,
    ROUND(SUM(jp_sales)) AS Japan_sales,
    ROUND(SUM(other_sales)) AS Other_sales,
    ROUND(SUM(global_sales)) AS global_sales
FROM vgsales
GROUP BY platform
ORDER BY global_sales DESC;
```

------------------------------------------------------------------------

## 🔍 Key Insights

-   🎮 **Wii Sports** is the best selling game globally
-   🏢 **Electronic Arts** is the #1 publisher by total sales
-   🕹️ **PS2** is the best selling platform of all time with 1.26K sales
-   🌎 **North America** contributes nearly **49%** of total global revenue
-   🎯 **Action** is the most dominant genre by volume
-   📈 Video game industry **peaked in 2008** and declined post 2010
-   🇯🇵 **Japan** shows unique preferences — stronger in RPG genres
-   💡 Revenue is **heavily concentrated** among a few blockbuster titles

------------------------------------------------------------------------

## 💡 Business Recommendations

1.  **Prioritize Action & Sports genres** — consistently high demand
2.  **Focus on NA & EU markets** for maximum revenue generation
3.  **Customize RPG content** specifically for Japanese markets
4.  **Platform partnerships** are critical for commercial success
5.  **Concentrate marketing** on potential blockbuster titles
6.  **Analyze post-2010 decline** to adapt to digital transformation

------------------------------------------------------------------------

## 🛠 Tools & Technologies

| Tool             | Purpose                        |
|------------------|--------------------------------|
| Python (Pandas)  | Data cleaning & EDA            |
| SQLAlchemy       | Database connectivity          |
| Jupyter Notebook | Development environment        |
| SQL (MySQL)      | Business queries on 2 datasets |
| Power BI         | Interactive dashboard          |

------------------------------------------------------------------------

## 📦 Requirements

``` txt
pandas
sqlalchemy
jupyter
pymysql
```

> 📊 **Power BI Desktop** is also required to open the `.pbix` file Download from [Microsoft Power BI](https://powerbi.microsoft.com/desktop)

------------------------------------------------------------------------

## 📁 Project Structure

```         
video-games-sales-analysis/
│
├── 📓 video_games.ipynb          # Jupyter Notebook (EDA)
│
├── 📂 dataset/
│   ├── games.csv                 # Game metadata dataset
│   └── vgsales.csv               # Video game sales dataset
│
├── 📂 dashboard/
│   └── vg_dashboard.pbix             # Power BI dashboard file
│   └── dashboard.png           # Power BI dashboard screenshot
│
├── 🗄️ video_games_sql.sql        # All SQL queries (2 datasets)
│
├── 📄 video_games_report.pdf     # Detailed project report
│
└── README.md
```

------------------------------------------------------------------------

## ▶ How to Run

### Python EDA

``` bash
# Step 1 — Clone the repository
git clone https://github.com/awasthisakshi000-code/video-games-sales-analysis.git

# Step 2 — Navigate to project folder
cd video-games-sales-analysis

# Step 3 — Install required libraries
pip install -r requirements.txt

# Step 4 — Open Jupyter Notebook
jupyter notebook video_games.ipynb
```

### SQL Queries

``` bash
# Step 1 — Import both datasets into MySQL
# Step 2 — Open video_games_sql.sql in MySQL Workbench
# Step 3 — Run queries one by one or all at once
```

### Power BI Dashboard

``` bash
# Step 1 — Open video_games_dashboard.pbix in Power BI Desktop
# Step 2 — Refresh data source if needed
# Step 3 — Explore interactive dashboard with platform/year filters
```

------------------------------------------------------------------------

## 📑 Additional Resources

-   📄 `video_games_report.pdf` — Complete written report with all insights and business recommendations

------------------------------------------------------------------------

## 🙋‍♀️ About Me

**Sakshi Awasthi** — Data Analyst Intern at Labmentrix

Passionate about turning raw data into meaningful business insights.

📧 Connect with me on [LinkedIn](https://www.linkedin.com/in/sakshiawasthi000/) \| [EMAIL](awasthi.sakshi000@gmail.com)

------------------------------------------------------------------------

## ⭐ If you found this project useful, give it a star!
