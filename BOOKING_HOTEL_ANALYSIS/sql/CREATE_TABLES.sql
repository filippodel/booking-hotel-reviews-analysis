PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS hotels (
    hotel_id INTEGER PRIMARY KEY,
    Hotel_Name TEXT NOT NULL,
    Hotel_Address TEXT NOT NULL,
    city TEXT,
    country TEXT,
    lat REAL,
    lng REAL,
    Average_Score REAL,
    Total_Number_of_Reviews INTEGER
);

CREATE TABLE IF NOT EXISTS reviewers (
    reviewer_id INTEGER PRIMARY KEY,
    Reviewer_Nationality TEXT,
    Total_Number_of_Reviews_Reviewer_Has_Given INTEGER
);

CREATE TABLE IF NOT EXISTS reviews (
    review_id INTEGER PRIMARY KEY,
    hotel_id INTEGER NOT NULL,
    reviewer_id INTEGER NOT NULL,
    Review_Date TEXT,
    Reviewer_Score REAL,
    Negative_Review TEXT,
    Positive_Review TEXT,
    Tags TEXT,
    days_since_review TEXT,
    review_year INTEGER,
    review_month INTEGER,
    review_year_month TEXT,
    positive_length INTEGER,
    negative_length INTEGER,
    review_length INTEGER,
    sentiment_word_balance INTEGER,
    score_category TEXT,
    FOREIGN KEY (hotel_id) REFERENCES hotels(hotel_id),
    FOREIGN KEY (reviewer_id) REFERENCES reviewers(reviewer_id)
);

CREATE TABLE IF NOT EXISTS hotel_stats (
    hotel_id INTEGER PRIMARY KEY,
    calculated_reviews INTEGER,
    avg_reviewer_score REAL,
    avg_average_score REAL,
    avg_review_length REAL,
    avg_sentiment_balance REAL,
    FOREIGN KEY (hotel_id) REFERENCES hotels(hotel_id)
);
