-- 1. Andamento recensioni per mese e anno
SELECT review_year, review_month, COUNT(*) AS num_reviews
FROM reviews
GROUP BY review_year, review_month
ORDER BY review_year, review_month;

-- 2. Hotel con picco recensioni mensile
SELECT h.Hotel_Name, r.review_year_month, COUNT(*) AS reviews_in_month
FROM reviews r JOIN hotels h ON r.hotel_id = h.hotel_id
GROUP BY h.Hotel_Name, r.review_year_month
ORDER BY reviews_in_month DESC
LIMIT 10;

-- 3. Top 10 nazionalita per numero recensioni e score medio
SELECT rv.Reviewer_Nationality, COUNT(*) AS num_reviews, ROUND(AVG(r.Reviewer_Score),2) AS avg_score
FROM reviews r JOIN reviewers rv ON r.reviewer_id = rv.reviewer_id
GROUP BY rv.Reviewer_Nationality
ORDER BY num_reviews DESC
LIMIT 10;

-- 4. % contributo top nazionalita
WITH nat AS (
 SELECT rv.Reviewer_Nationality AS nationality, COUNT(*) AS n
 FROM reviews r JOIN reviewers rv ON r.reviewer_id = rv.reviewer_id
 GROUP BY rv.Reviewer_Nationality
), total AS (SELECT SUM(n) AS total_n FROM nat)
SELECT nationality, n, ROUND(100.0*n/total_n,2) AS pct_total
FROM nat, total
ORDER BY n DESC
LIMIT 10;

-- 5. UK vs altri
SELECT CASE WHEN rv.Reviewer_Nationality = 'United Kingdom' THEN 'UK' ELSE 'Other' END AS group_name,
       COUNT(*) AS num_reviews, ROUND(AVG(r.Reviewer_Score),2) AS avg_score
FROM reviews r JOIN reviewers rv ON r.reviewer_id = rv.reviewer_id
GROUP BY group_name;

-- 6. Hotel con maggior Average Score e numero recensioni
SELECT h.Hotel_Name, h.city, h.Average_Score, COUNT(*) AS dataset_reviews, ROUND(AVG(r.Reviewer_Score),2) AS avg_reviewer_score
FROM reviews r JOIN hotels h ON r.hotel_id=h.hotel_id
GROUP BY h.hotel_id
HAVING dataset_reviews >= 100
ORDER BY h.Average_Score DESC, dataset_reviews DESC
LIMIT 10;

-- 7. Gap Reviewer Score vs Average Score
SELECT h.Hotel_Name, h.city, ROUND(AVG(r.Reviewer_Score)-h.Average_Score,2) AS score_gap, COUNT(*) AS reviews
FROM reviews r JOIN hotels h ON r.hotel_id=h.hotel_id
GROUP BY h.hotel_id
HAVING reviews >= 100
ORDER BY score_gap DESC
LIMIT 10;

-- 8. Distribuzione recensioni per citta
SELECT h.city, COUNT(*) AS num_reviews, ROUND(AVG(r.Reviewer_Score),2) AS avg_score
FROM reviews r JOIN hotels h ON r.hotel_id=h.hotel_id
GROUP BY h.city
ORDER BY num_reviews DESC;

-- 9. Lunghezza recensioni per categoria score
SELECT score_category, COUNT(*) AS num_reviews, ROUND(AVG(review_length),2) AS avg_review_length
FROM reviews
GROUP BY score_category
ORDER BY avg_review_length DESC;

-- 10. Bucket lunghezza recensione vs Reviewer Score
SELECT CAST(review_length/25 AS INT)*25 AS length_bucket, COUNT(*) AS n, ROUND(AVG(Reviewer_Score),2) AS avg_score
FROM reviews
GROUP BY length_bucket
ORDER BY length_bucket;
