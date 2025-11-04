SELECT name
FROM user u
JOIN (
    SELECT user_id
    FROM operations
    GROUP BY user_id
    HAVING COUNT(*) = (
        SELECT COUNT(*)
        FROM operations
        GROUP BY user_id
        ORDER BY COUNT(*) DESC
        LIMIT 1
    ) 
) x ON x.user_id = u.user_id