SELECT item_id, COUNT(*) AS borrow_count
FROM operations
GROUP BY item_id
ORDER BY borrow_count DESC
LIMIT 5
