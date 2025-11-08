DELIMITER //

-- Trigger before insert
CREATE TRIGGER trg_before_insert_operation
BEFORE INSERT ON Operations
FOR EACH ROW
BEGIN
    DECLARE current_status ENUM('BORROWED', 'EXIST', 'BANNED');
    DECLARE CONTINUE HANDLER FOR NOT FOUND
	SIGNAL SQLSTATE '45000'
	SET MESSAGE_TEXT = 'Invalid item_id: item does not exist in LibraryItem';

    SELECT status INTO current_status 
    FROM LibraryItem 
    WHERE item_id = NEW.item_id;
    
    IF current_status = 'BORROWED' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot borrow: item is already borrowed';
    END IF;
    
    IF NEW.return_date IS NULL THEN
        UPDATE LibraryItem 
        SET status = 'BORROWED' 
        WHERE item_id = NEW.item_id;
    END IF;
END;
//

-- Trigger after update
CREATE TRIGGER trg_before_update_operation
BEFORE UPDATE ON Operations
FOR EACH ROW
BEGIN
	IF NEW.return_date IS NOT NULL THEN
		IF NEW.return_date < NEW.borrow_date THEN
			SIGNAL SQLSTATE '45000'
			SET MESSAGE_TEXT = 'Return date cannot be before borrow date.';
		END IF;

		IF NEW.return_date > CURDATE() THEN
			SIGNAL SQLSTATE '45000'
			SET MESSAGE_TEXT = 'Return date cannot be in the future.';
		END IF;
	END IF;
    
    IF OLD.return_date IS NULL AND NEW.return_date IS NOT NULL THEN
        UPDATE LibraryItem 
        SET status = 'EXIST' 
        WHERE item_id = NEW.item_id;
    END IF;
END;
//
DELIMITER ;
