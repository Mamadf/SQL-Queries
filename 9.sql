SELECT AVG(count)
FROM (
SELECT user_id ,  COUNT(*) AS count
FROM operations
GROUP BY user_id) 
AS user_count

