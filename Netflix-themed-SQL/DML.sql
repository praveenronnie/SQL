INSERT INTO users(username, email, plan) VALUES
('Praveen', 'praveen123@gmail.com', 'Premium'),
('John Doe', 'john.doe@example.com', 'Premium'),
('Jane Smith', 'jane.smith@example.com', 'Standard'),
('Alice Johnson', 'alice.johnson@example.com', 'Basic'),
('ABC', 'abc.brown@example.com', 'Premium'),
('Dragon', 'dragon.smith@example.com', 'Standard'),
('Welcome', 'welcome.johnson@example.com', 'Basic');

INSERT INTO movie(title, genre, release_year, rating) VALUES
('Stranger Things', 'Drama', 2016, 8.7),
('Breaking Bad', 'Crime', 2008, 9.5),
('The Crown', 'History', 2016, 8.6),
('The Witcher', 'Fantasy', 2019, 8.2),
('Titanic', 'Romance', 1999, 8.8),
('Avatar', 'Sci-fi', 2010, 8.7),
('Suits', 'Crime', 2008, 9.5),
('Narnia', 'Fantasy', 2010, 8.6),
('Lord of the rings', 'Fantasy', 2001, 9.0),
('James Bond', 'Crime', 2006, 9.0);

INSERT INTO watch_history (user_id, movie_id, watched_date, completion_percentage) VALUES
(1, 1, '2025-01-05 10:15:00', 100),
(1, 2, '2025-01-10 14:30:00', 75),
(1, 3, '2025-02-02 20:00:00', 90),
(2, 2, '2025-01-12 18:45:00', 100),
(2, 4, '2025-02-14 09:20:00', 60),
(2, 5, '2025-03-01 21:10:00', 85),
(3, 1, '2025-01-20 11:00:00', 40),
(3, 6, '2025-02-05 19:25:00', 100),
(3, 7, '2025-03-10 22:40:00', 95),
(4, 8, '2025-01-18 08:10:00', 100),
(4, 9, '2025-02-22 17:35:00', 70),
(4, 10, '2025-03-12 13:50:00', 50),
(5, 3, '2025-01-25 16:00:00', 100),
(5, 5, '2025-02-10 12:15:00', 80),
(5, 6, '2025-03-18 19:45:00', 90),
(6, 7, '2025-01-08 21:30:00', 65),
(6, 8, '2025-02-16 10:05:00', 100),
(6, 9, '2025-03-05 14:25:00', 55),
(7, 10, '2025-01-28 09:40:00', 100),
(7, 1, '2025-02-18 20:20:00', 85),
(7, 2, '2025-03-20 11:55:00', 100);


INSERT INTO review (movie_id, user_id, review_text, rating, review_date) VALUES
(1, 1, 'Amazing storyline and great characters!', 4.5, '2024-02-07'),
(2, 2, 'Intense and thrilling!', 5.0, '2024-02-08'),
(3, 3, 'Good show, but slow at times.', 3.5, '2024-02-12'),
(4, 4, 'Fantastic visuals and acting.', 4.8, '2024-02-16'),
(5, 5, 'A timeless romantic movie.', 4.7, '2024-02-20'),
(6, 1, 'Visually stunning but story is average.', 3.8, '2024-02-22'),
(7, 2, 'Great dialogues and legal drama.', 4.6, '2024-03-01'),
(8, 3, 'Loved the fantasy world and characters.', 4.4, '2024-03-03'),
(9, 4, 'One of the best fantasy movies ever.', 5.0, '2024-03-05'),
(10, 5, 'Action-packed and entertaining.', 4.2, '2024-03-08'),
(1, 6, 'Rewatched and still amazing!', 4.9, '2024-03-10'),
(2, 7, 'Masterpiece with deep plot.', 5.0, '2024-03-12'),
(3, 1, 'Decent but not very engaging.', 3.2, '2024-03-15'),
(4, 2, 'Great performance by cast.', 4.6, '2024-03-18'),
(5, 3, 'Beautiful and emotional.', 4.8, '2024-03-20'),
(6, 4, 'Good visuals, average story.', 3.9, '2024-03-22');