DELIMITER //

CREATE PROCEDURE borrow_item(
    IN p_item_id INT,
    IN p_user_id INT
)
BEGIN
    DECLARE v_status ENUM('BORROWED', 'EXIST', 'BANNED');
    DECLARE v_item_exists BOOLEAN DEFAULT TRUE;

    -- This handler triggers when SELECT returns no rows
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_item_exists = FALSE;

    START TRANSACTION;

    SELECT status INTO v_status
    FROM LibraryItem
    WHERE item_id = p_item_id
    FOR UPDATE;

    IF v_item_exists = FALSE THEN
        ROLLBACK;
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Item with given item_id does not exist.';
    END IF;

    IF v_status <> 'EXIST' THEN
        ROLLBACK;
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'This item is not available for borrowing (already borrowed or banned).';
    END IF;

    INSERT INTO Operations (borrow_date, due_date, return_date, item_id, user_id)
    VALUES (CURDATE(), DATE_ADD(CURDATE(), INTERVAL 10 DAY), NULL, p_item_id, p_user_id);

    UPDATE LibraryItem
    SET status = 'BORROWED'
    WHERE item_id = p_item_id;

    COMMIT;
END;
//

DELIMITER ;
