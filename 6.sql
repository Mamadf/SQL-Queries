SELECT u.name ,COUNT(o.item_id) 
FROM operations o
JOIN user u
ON u.user_id = o.user_id
GROUP BY o.user_id , u.name
