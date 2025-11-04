SELECT o.item_id , l.title, l.author
FROM operations o
JOIN libraryitem l
ON o.item_id = l.item_id
WHERE user_id = 4 -- you can set user here 
AND return_date > due_date   