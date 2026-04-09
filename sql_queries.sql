 -- games.csv (Game Metadata Only)
 select * from games;
 
-- 🌟 What are the top-rated games by user reviews?
select name, rating, number_of_reviews as review_account from games
where rating is not null
order by rating DESC
limit 10;

-- 🧑‍ Which developers (Teams) have the highest average ratings?
select team as developer_team, round(avg(rating), 2) as avg_rating from games
group by team
order by avg_rating DESC
limit 5;

-- 🧩 What are the most common genres in the dataset?
select genres, count(*) as total_games from games
group by genres
order by total_games DESC
limit 10;

-- ⏳ Which games have the highest backlog compared to wishlist?
select name, backlogs, wishlist, (backlogs-wishlist)
as backlog_minus_wishlist from games
order by backlog_minus_wishlist
limit 10;

-- 🗓️ What is the game release trend across years?
select count(name), year from games
group by year;

-- 🔎 What is the distribution of user ratings?
select rating, count(rating) from games
group by rating
order by count(rating) DESC;

-- 🧑 What are the top 10 most wishlisted games?
select name, wishlist from games
order by wishlist DESC
limit 10;

-- 🔬 What’s the average number of plays per genre?
select genres, avg(plays) as avg_number_of_plays from games
group by genres
order by avg_number_of_plays;

-- 🏢 Which developer studios are the most productive and impactful?
SELECT 
    team AS developer_studio,
    COUNT(*) AS total_games
FROM games
WHERE team IS NOT NULL AND team <> ''
GROUP BY team
ORDER BY total_games DESC
LIMIT 10;

-- 💰 vgsales.csv (Sales Data Only)
select * from vgsales;

-- 🌍 Which region generates the most game sales?
select round(sum(na_sales), 2) as N_America_sales, 
	round(sum(eu_sales), 2) as Europe_sales, 
    round(sum(jp_sales), 2) as Japan_sales, 
    round(sum(other_sales), 2) as other_sales 
    from vgsales;

-- 🕹️ What are the best-selling platforms?
select platform, round(sum(global_sales), 2) as sales from vgsales
group by platform
order by sales DESC;

-- 📅 What’s the trend of game releases and sales over years?
select year, count(name) as no_of_released_games from vgsales
group by year
order by no_of_released_games DESC;

-- 🏢 Who are the top publishers by sales?
SELECT 
    publisher,
    ROUND(SUM(global_sales), 2) AS total_sales
FROM vgsales
WHERE publisher IS NOT NULL AND publisher <> ''
GROUP BY publisher
ORDER BY total_sales DESC;

-- 🔝 Which games are the top 10 best-sellers globally?
select name, round(sum(global_sales)) as global_sale from vgsales
group by name
order by global_sale DESC
limit 10;

-- 🧭 How do regional sales compare for specific platforms?
select platform,
	round(sum(na_sales)) as NAmerica_sales,
    round(sum(eu_sales)) as Europe_sales,
    round(sum(jp_sales)) as Japan_sales,
    round(sum(other_sales)) as Other_sale,
    round(sum(global_sales)) as global_sale
    from vgsales
group by platform
order by global_sale DESC;

