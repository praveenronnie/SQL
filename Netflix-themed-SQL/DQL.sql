-- 1. List all users subscribed to the Premium 
SELECT * FROM users WHERE plan ='Premium';

-- 2. Retrieve all movies in the Drama genre with a rating higher than 8.5:
SELECT * FROM movie WHERE genre = 'DRAMA' AND rating > 8.5;

-- 3. Find the average rating of all movies released after 2015:
SELECT AVG(rating) as avg_ratings FROM movie WHERE release_year > 2015;

-- 4. List the names of users who have watched the movie Stranger Things along with their completion percentage:
SELECT u.user_id, u.username, m.title, wh.completion_percentage FROM watch_history AS wh
JOIN users AS u ON u.user_id = wh.user_id
JOIN movie AS m ON m.movie_id = wh.movie_id
HAVING m.title = 'Stranger Things';

-- 5. Find the name of the user(s) who rated a movie the highest among all reviews:
SELECT u.username, r.rating FROM review as r 
JOIN users AS u ON u.user_id = r.user_id
WHERE r.rating = (SELECT MAX(rating) FROM review);

-- 6. Calculate the number of movies watched by each user and sort by the highest count:
SELECT u.user_id, u.username, SUM(wh.watch_id) AS total_movies FROM watch_history AS wh
JOIN users AS u ON u.user_id = wh.user_id
GROUP BY u.user_id 
ORDER BY total_movies DESC;


-- 7.List all movies watched by John Doe, including their genre, rating, and his completion percentage:
SELECT m.title, m.genre,  m.rating, wh.completion_percentage FROM watch_history AS wh
JOIN movie AS m ON m.movie_id = wh.movie_id
JOIN users AS u ON u.user_id = wh.user_id
WHERE u.username = 'John Doe';

-- 8.Update the movie's rating for Stranger Things:
UPDATE movie SET rating = 9.5 WHERE title= 'Stranger Things';

-- 9.Remove all reviews for movies with a rating below 4.0:
DELETE FROM review WHERE rating < 4.0;

-- 10. Fetch all users who have reviewed a movie but have not watched it completely (completion percentage < 100):
SELECT u.user_id, u.username , wh.completion_percentage FROM users as u
JOIN watch_history AS wh ON wh.user_id = u.user_id
WHERE wh.completion_percentage < 100 ORDER BY wh.completion_percentage DESC;

-- 11. List all movies watched by John Doe along with their genre and his completion percentage:
SELECT m.title, m.genre,  m.rating, wh.completion_percentage FROM watch_history AS wh
JOIN movie AS m ON m.movie_id = wh.movie_id
JOIN users AS u ON u.user_id = wh.user_id
WHERE u.username = 'John Doe';

-- 12.Retrieve all users who have reviewed the movie Stranger Things, including their review text and rating:
SELECT u.user_id, u.username, m.title, r.review_text, r.rating FROM review AS r 
JOIN users AS u ON u.user_id = r.user_id
JOIN movie AS m ON m.movie_id = r.movie_id
WHERE m.title = 'Stranger Things';

-- 13. Fetch the watch history of all users, including their name, email, movie title, genre, watched date, and completion percentage:
SELECT u.user_id, u.username, u.email, m.title, m.genre, wh.watched_date, wh.completion_percentage FROM watch_history as wh
JOIN users AS u ON u.user_id = wh.user_id
JOIN movie AS m ON m.movie_id = wh.movie_id;

-- 14.List all movies along with the total number of reviews and average rating for each movie, including only movies with at least two reviews:
SELECT m.movie_id, m.title, SUM(r.review_id) AS total_movie_reviews, AVG(r.rating) AS avg_movie_rating FROM review as r
JOIN movie AS m ON m.movie_id = r.movie_id
GROUP BY m.movie_id HAVING SUM(r.review_id) > 1