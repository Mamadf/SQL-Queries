SELECT o.item_id , l.title, l.author
FROM operations o
JOIN libraryitem l
ON o.item_id = l.item_id
WHERE return_date IS NULL

-- SELECT item_id, title , author FROM libraryitem
-- WHERE status = 'BORROWED'  

-- same output