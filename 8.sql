SELECT l.title, l.author, o.borrow_date, o.due_date, o.return_date
FROM LibraryItem l
JOIN operations o 
ON l.item_id = o.item_id
WHERE 
    o.user_id = 3  
    AND o.return_date BETWEEN '2025-02-01' AND '2025-04-01';
