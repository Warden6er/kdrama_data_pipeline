/*
Create a view for Power BI analytics
*/
CREATE OR REPLACE VIEW view_kdrama_Dashb AS
SELECT 
    f.show_id,
    f.name AS show_name,
    f.rating,
    f.rank_num,
    f.duration_min,
    f.duration_days,
    f.year_of_release,
    f.aired_start_date,
    f.aired_end_date,
    g.genre_name,
    g.genre_key
FROM fact_shows f
INNER JOIN bridge_show_genre b ON f.show_id = b.show_id
INNER JOIN dim_genre g ON b.genre_key = g.genre_key;

-- ANALYTICS QUERY VIEWS

-- 1) Top 20 lowest rated shows
CREATE VIEW top_20_lowest_rated_show AS
SELECT 
    f.name,
    f.rank_num,
    f.rating
FROM fact_shows as f
inner join bridge_show_genre as b on f.show_id = b.show_id
inner join dim_genre as d on b.genre_key = d.genre_key
order by f.rating, f.rank_num DESC
LIMIT 20;

-- 2) Top 10 highest rated shows
CREATE VIEW top_10_highest_rated_show AS
SELECT 
    f.name,
    f.rank_num,
    f.rating,
    LISTAGG(d.genre_name, ', ') WITHIN GROUP (ORDER BY d.genre_name) AS genres
FROM fact_shows as f
inner join bridge_show_genre as b on f.show_id = b.show_id
inner join dim_genre as d on b.genre_key = d.genre_key
GROUP BY f.name, f.rank_num, f.rating
order by f.rating DESC, f.rank_num ASC
LIMIT 10;