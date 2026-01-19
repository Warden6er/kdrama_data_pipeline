CREATE OR REPLACE TABLE fact_shows(
    show_id INT AUTOINCREMENT PRIMARY KEY,
    name VARCHAR(500),
    aired_start_date DATE,
    aired_end_date DATE,
    year_of_release INT,
    rating DECIMAL,
    rank_num INT,
    duration_min INT,
    duration_days INT
);

CREATE OR REPLACE TABLE dim_genre(
    genre_key INT AUTOINCREMENT PRIMARY KEY,
    genre_name VARCHAR(100)
);

CREATE OR REPLACE TABLE bridge_show_genre(
    show_id INT,
    genre_key INT,
    PRIMARY KEY (show_id, genre_key),
    FOREIGN KEY (show_id) REFERENCES fact_shows(show_id),
    FOREIGN KEY (genre_key) REFERENCES dim_genre(genre_key)
);
