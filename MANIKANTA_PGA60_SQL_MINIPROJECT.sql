CREATE DATABASE IF NOT EXISTS Social_Media;
USE Social_Media;

-- ==============================================================
 
-- Q1. Most Active Users (Posts + Comments)
-- Objective : Find top 10 users based on combined number of posts and comments.
-- Example GenAI Prompt :
--   "Write SQL to find top 10 active users combining posts and comments count."
-- Write your query below
-- -----------------YOUR CODE------------
SELECT u.username,
COUNT(DISTINCT p.post_id) AS post_count,
COUNT(DISTINCT c.comment_id) AS comment_count,
(COUNT(DISTINCT p.post_id) + COUNT(DISTINCT c.comment_id)) AS total_activity
FROM users u
LEFT JOIN posts p ON u.user_id = p.user_id
LEFT JOIN comments c ON u.user_id = c.user_id
GROUP BY u.user_id, u.username
ORDER BY total_activity DESC
LIMIT 10;
-- Solution Summary --
-- Top 10 users ranked by combined posts and comments
-- ==============================================================
-- Q2. Most Liked Posts and Creators
-- Objective : Identify posts with maximum likes along with their creator.
-- Example GenAI Prompt :
--   "Show top 10 posts with most likes and username."


SELECT p.post_id, u.username, COUNT(l.like_id) AS like_count
FROM posts p
JOIN users u ON p.user_id = u.user_id
LEFT JOIN likes l ON p.post_id = l.post_id
GROUP BY p.post_id, u.username
ORDER BY like_count DESC
LIMIT 10;
-- Solution Summary --
-- Shows the 10 posts with the most likes and their creators.
-- ==============================================================
-- Q3. Top Countries by Average Engagement
-- Objective : Find countries with the highest average likes per post.
-- Example GenAI Prompt :
--   "Which countries have highest average likes per post?"
-- --------------------------------------------------------------
SELECT u.country,
       AVG(like_counts.like_count) AS avg_likes_per_post
FROM users u
JOIN posts p ON u.user_id = p.user_id
LEFT JOIN (
    SELECT post_id, COUNT(like_id) AS like_count
    FROM likes
    GROUP BY post_id
) like_counts ON p.post_id = like_counts.post_id
GROUP BY u.country
ORDER BY avg_likes_per_post DESC;

-- Solution Summary --
-- Countries ranked by average likes per post.

-- ==============================================================
-- Q4. Trending Hashtags (Used in >20 Posts)
-- ==============================================================
-- Objective : Find hashtags that appear in more than 20 posts.
-- Example GenAI Prompt :
--   "Find hashtags used in more than 20 posts."
-- --------------------------------------------------------------
-- Your Code ...
SELECT h.tag_name, COUNT(DISTINCT ph.post_id) AS post_count
FROM hashtags h
JOIN post_hashtags ph ON h.hashtag_id = ph.hashtag_id
GROUP BY h.hashtag_id, h.tag_name
HAVING COUNT(DISTINCT ph.post_id) > 20
ORDER BY post_count DESC;

-- Solution Summary -- 
-- Finds hashtags appearing in more than 20 posts.

-- ==============================================================
-- Q5. Top Influencers (Users with Most Followers)
-- ==============================================================
-- Objective : List users with the highest follower count.
-- Example GenAI Prompt :
--   "Find users with maximum followers."
-- --------------------------------------------------------------
-- Your Code ...
SELECT u.username, COUNT(f.follower_user_id) AS follower_count
FROM users u
JOIN followers f ON u.user_id = f.user_id
GROUP BY u.user_id, u.username
ORDER BY follower_count DESC
LIMIT 10;

-- Solution Summary -- 
-- Lists the users with the highest follower counts.

-- Q6. Followers Who Never Interacted
-- ==============================================================
-- Objective : Identify users who follow others but have never liked or commented.
-- Example GenAI Prompt :
--   "Show users who follow others but never interacted."
-- --------------------------------------------------------------
-- Your Code ...

SELECT DISTINCT u.username
FROM users u
JOIN followers f ON u.user_id = f.follower_user_id
WHERE u.user_id NOT IN (
    SELECT user_id FROM likes
    UNION
    SELECT user_id FROM comments
);

-- Solution Summary -- 
-- Identifies users who follow others but never liked or commented.

-- Q7. Hashtags with Highest Engagement
-- ==============================================================
-- Objective : Calculate total engagement (likes + comments) for each hashtag.
-- Example GenAI Prompt :
--   "Calculate engagement score per hashtag."
-- --------------------------------------------------------------
-- Your Code ...
SELECT h.tag_name,
       COALESCE(SUM(l.like_count),0) + COALESCE(SUM(c.comment_count),0) AS engagement_score
FROM hashtags h
JOIN post_hashtags ph ON h.hashtag_id = ph.hashtag_id
LEFT JOIN (
    SELECT post_id, COUNT(like_id) AS like_count
    FROM likes
    GROUP BY post_id
) l ON ph.post_id = l.post_id
LEFT JOIN (
    SELECT post_id, COUNT(comment_id) AS comment_count
    FROM comments
    GROUP BY post_id
) c ON ph.post_id = c.post_id
GROUP BY h.hashtag_id, h.tag_name
ORDER BY engagement_score DESC;

-- Solution Summary -- 
-- Calculates engagement score (likes + comments) for each hashtag.

-- Q8. Busiest Posting Hours or Days
-- ==============================================================
-- Objective : Find which hour/day sees most posting activity.
-- Example GenAI Prompt :
--   "Write SQL to show which hour or weekday sees most posts."
-- --------------------------------------------------------------
-- Your Code ...
SELECT HOUR(created_at) AS post_hour, COUNT(*) AS post_count
FROM posts
GROUP BY HOUR(created_at)
ORDER BY post_count DESC;

-- By weekday
SELECT DAYNAME(created_at) AS post_day, COUNT(*) AS post_count
FROM posts
GROUP BY DAYNAME(created_at)
ORDER BY post_count DESC;

-- Solution Summary -- 
-- Shows which hours and weekdays have the most posting activity.

-- Q9. Inactive Users
-- ==============================================================
-- Objective : Find users who have never posted, liked, or commented.
-- Example GenAI Prompt :
--   "Find users who have never posted, liked, or commented."
-- --------------------------------------------------------------
-- Your Code ...
SELECT u.username
FROM users u
WHERE u.user_id NOT IN (SELECT user_id FROM posts)
  AND u.user_id NOT IN (SELECT user_id FROM likes)
  AND u.user_id NOT IN (SELECT user_id FROM comments);

-- Solution Summary -- 
-- Finds users who have never posted, liked, or commented.

-- Q10. Top Countries with Most Influencers
-- ==============================================================
-- Objective : Identify countries with the highest number of influencers.
-- Example GenAI Prompt :
--   "Generate SQL to find countries that have the most followed users."
-- --------------------------------------------------------------
-- Your Code ...

SELECT u.country, COUNT(u.user_id) AS influencer_count
FROM users u
JOIN (
    SELECT user_id, COUNT(follower_user_id) AS follower_count
    FROM followers
    GROUP BY user_id
    HAVING COUNT(follower_user_id) > 0
) f ON u.user_id = f.user_id
GROUP BY u.country
ORDER BY influencer_count DESC;

-- Solution Summary -- 
-- Identifies countries with the highest number of influencers.


-- BONUS CHALLENGES--------------------

-- 1. Engagement rate = (likes + comments) / posts
SELECT u.username,
       (COUNT(DISTINCT l.like_id) + COUNT(DISTINCT c.comment_id)) / 
       NULLIF(COUNT(DISTINCT p.post_id),0) AS engagement_rate
FROM users u
LEFT JOIN posts p ON u.user_id = p.user_id
LEFT JOIN likes l ON p.post_id = l.post_id
LEFT JOIN comments c ON p.post_id = c.post_id
GROUP BY u.user_id, u.username
ORDER BY engagement_rate DESC;

-- Solution Summary --
-- Calculates engagement rate for each user.

-- 2. Mutual followers
SELECT f1.user_id AS user_a, f1.follower_user_id AS user_b
FROM followers f1
JOIN followers f2
  ON f1.user_id = f2.follower_user_id
 AND f1.follower_user_id = f2.user_id;

-- Solution Summary --
-- Finds pairs of users who follow each other.

-- 3. Most used hashtags by top 5 influencers
WITH top_influencers AS (
    SELECT u.user_id
    FROM users u
    JOIN followers f ON u.user_id = f.user_id
    GROUP BY u.user_id
    ORDER BY COUNT(f.follower_user_id) DESC
    LIMIT 5
)
SELECT h.tag_name, COUNT(*) AS usage_count
FROM posts p
JOIN post_hashtags ph ON p.post_id = ph.post_id
JOIN hashtags h ON ph.hashtag_id = h.hashtag_id
WHERE p.user_id IN (SELECT user_id FROM top_influencers)
GROUP BY h.tag_name
ORDER BY usage_count DESC;


-- Solution Summary --
-- Shows most used hashtags among top 5 influencers.

-- 4. Country-wise engagement leaderboard
SELECT u.country,
       SUM(l.like_count) + SUM(c.comment_count) AS total_engagement
FROM users u
JOIN posts p ON u.user_id = p.user_id
LEFT JOIN (
    SELECT post_id, COUNT(like_id) AS like_count
    FROM likes
    GROUP BY post_id
) l ON p.post_id = l.post_id
LEFT JOIN (
    SELECT post_id, COUNT(comment_id) AS comment_count
    FROM comments
    GROUP BY post_id
) c ON p.post_id = c.post_id
GROUP BY u.country
ORDER BY total_engagement DESC;

-- Solution Summary --
-- Ranks countries by total engagement (likes + comments).

-- REFLECTION


-- 1. How did GenAI assist you in solving these queries?
--    • Helped translate business questions into correct SQL queries.
--    • Ensured joins, groupings, and aggregations matched the schema.
--    • Provided ready-to-run queries with summaries for clarity.

-- 2. What optimization tips did you learn?
--    • Use subqueries to pre-calculate likes/comments for efficiency.
--    • Apply LEFT JOIN to include users/posts even with no activity.
--    • Use GROUP BY with aggregate functions carefully to avoid duplicates.
--    • Add LIMIT to restrict results for top-N queries.

-- 3. What business insights stood out to you?
--    • Identifying top influencers shows who drives engagement.
--    • Trending hashtags reveal content themes that attract users.
--    • Country-level analysis highlights regional differences in activity.
--    • Inactive users and silent followers show untapped engagement potential.






