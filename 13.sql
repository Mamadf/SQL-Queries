SELECT l.title, borrow_date, return_date 
FROM operations o
JOIN libraryitem l
ON o.item_id = l.item_id