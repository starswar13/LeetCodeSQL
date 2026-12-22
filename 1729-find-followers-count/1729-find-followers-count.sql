# Write your MySQL query statement below
SELECT user_id , COUNT(DISTINCt follower_id) AS followers_count
FROM Followers
GROUP BY user_id
