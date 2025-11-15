/*
--------------------------------
-- Database: social_media_db
--------------------------------
*/
CREATE TABLE IF NOT EXISTS SocialUsers (
    user_id INTEGER PRIMARY KEY,
    username TEXT NOT NULL,
    join_date DATE
);

CREATE TABLE IF NOT EXISTS Posts (
    post_id INTEGER PRIMARY KEY,
    user_id INTEGER,
    post_text TEXT,
    post_time DATETIME,
    likes INTEGER,
    FOREIGN KEY (user_id) REFERENCES SocialUsers(user_id)
);

CREATE TABLE IF NOT EXISTS Comments (
    comment_id INTEGER PRIMARY KEY,
    post_id INTEGER,
    user_id INTEGER,
    comment_text TEXT,
    comment_time DATETIME,
    FOREIGN KEY (post_id) REFERENCES Posts(post_id),
    FOREIGN KEY (user_id) REFERENCES SocialUsers(user_id)
);

-- SQL INSERT Statements for social_media_db
-- Total: 20 Inserts

-- Populate SocialUsers (7)
INSERT INTO SocialUsers (user_id, username, join_date) VALUES (1, 'nafiz_178', '2023-03-15');
INSERT INTO SocialUsers (user_id, username, join_date) VALUES (2, 'tarek_bd', '2023-07-20');
INSERT INTO SocialUsers (user_id, username, join_date) VALUES (3, 'laila_begum', '2024-01-10');
INSERT INTO SocialUsers (user_id, username, join_date) VALUES (4, 'rahul_roy', '2024-05-01');
INSERT INTO SocialUsers (user_id, username, join_date) VALUES (5, 'silent_user', '2023-11-11'); -- For nested query
INSERT INTO SocialUsers (user_id, username, join_date) VALUES (6, 'test_user', '2023-12-12'); -- For DELETE
INSERT INTO SocialUsers (user_id, username, join_date) VALUES (7, 'commenter_only', '2024-02-02'); -- For nested query

-- Populate Posts (8)
INSERT INTO Posts (post_id, user_id, post_text, post_time, likes) VALUES (101, 1, 'Cox''s Bazar trip!', '2025-10-10 12:00:00', 150);
INSERT INTO Posts (post_id, user_id, post_text, post_time, likes) VALUES (102, 1, 'My new project.', '2025-10-15 14:30:00', 75);
INSERT INTO Posts (post_id, user_id, post_text, post_time, likes) VALUES (103, 2, 'Biryani for lunch!', '2025-10-12 13:00:00', 200);
INSERT INTO Posts (post_id, user_id, post_text, post_time, likes) VALUES (104, 3, 'First post!', '2025-10-20 10:00:00', 50);
INSERT INTO Posts (post_id, user_id, post_text, post_time, likes) VALUES (105, 6, 'This is a test post.', '2025-10-21 11:00:00', 1); -- For DELETE
INSERT INTO Posts (post_id, user_id, post_text, post_time, likes) VALUES (106, 1, 'Coding late night.', '2025-10-22 02:00:00', 120);
INSERT INTO Posts (post_id, user_id, post_text, post_time, likes) VALUES (107, 2, 'Watching cricket match.', '2025-10-23 18:00:00', 180);
INSERT INTO Posts (post_id, user_id, post_text, post_time, likes) VALUES (108, 4, 'Rainy day in Dhaka.', '2025-10-24 09:00:00', 60);

-- Populate Comments (5)
INSERT INTO Comments (comment_id, post_id, user_id, comment_text, comment_time) VALUES (301, 101, 2, 'Great view!', '2025-10-10 13:00:00');
INSERT INTO Comments (comment_id, post_id, user_id, comment_text, comment_time) VALUES (302, 101, 3, 'Awesome!', '2025-10-10 14:00:00');
INSERT INTO Comments (comment_id, post_id, user_id, comment_text, comment_time) VALUES (303, 103, 1, 'Looks delicious!', '2025-10-12 13:30:00');
INSERT INTO Comments (comment_id, post_id, user_id, comment_text, comment_time) VALUES (304, 107, 4, 'Who is winning?', '2025-10-23 19:00:00');
INSERT INTO Comments (comment_id, post_id, user_id, comment_text, comment_time) VALUES (305, 103, 7, 'My favorite!', '2025-10-13 10:00:00');
