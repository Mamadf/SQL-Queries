CREATE VIEW BorrowedBooksView AS
SELECT 
    o.operation_id,
    o.item_id,
    l.title,
    l.author,
    o.user_id,
    o.borrow_date,
    o.due_date
FROM Operations o
JOIN LibraryItem l ON o.item_id = l.item_id
WHERE o.return_date IS NULL;

SELECT * FROM borrowedbooksview
WHERE WEEK(due_date, 1) = 21
  AND YEAR(due_date) = 2025;