DELIMITER //

-- Trigger before insert
CREATE TRIGGER trg_before_insert_operation
BEFORE INSERT ON Operations
FOR EACH ROW
BEGIN
    DECLARE current_status ENUM('BORROWED', 'EXIST', 'BANNED');
    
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
    IF NEW.return_date < NEW.borrow_date THEN
        SET NEW.return_date = NEW.borrow_date;
    END IF;

    IF NEW.return_date > CURDATE() THEN
        SET NEW.return_date = CURDATE();
    END IF;
    
    IF OLD.return_date IS NULL AND NEW.return_date IS NOT NULL THEN
        UPDATE LibraryItem 
        SET status = 'EXIST' 
        WHERE item_id = NEW.item_id;
    END IF;
END;
//
DELIMITER ;
