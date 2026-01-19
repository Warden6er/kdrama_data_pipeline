INSERT INTO fact_shows(name, aired_start_date, aired_end_date, year_of_release, rating, rank_num, duration_min, duration_days)
SELECT DISTINCT
    "NAME",
    "Aired Start Date",
    "Aired End Date",
    "Year of release",
    "Rating",
    "Rank Num",
    "Duration_min",
    "Duration_days"
FROM staging_data;

INSERT INTO dim_genre(genre_name)
SELECT DISTINCT
    "Genre"
FROM staging_data
ORDER BY "Genre";

INSERT INTO bridge_show_genre(show_id, genre_key)
SELECT DISTINCT
    f.show_id,
    d.genre_key
FROM staging_data AS s
INNER JOIN fact_shows as f ON s."NAME" = f.name
INNER JOIN dim_genre AS d ON s."Genre" = d.genre_name;