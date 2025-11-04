CREATE TABLE user (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
	name VARCHAR(100) NOT NULL
);

CREATE TABLE LibraryItem (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    author VARCHAR(100),
    publication_year YEAR,
    status ENUM('BORROWED', 'EXIST', 'BANNED') DEFAULT 'EXIST'
);

CREATE TABLE Book (
    item_id INT PRIMARY KEY,
    genre VARCHAR(50),
    page INT,
    FOREIGN KEY (item_id) REFERENCES LibraryItem(item_id) ON DELETE CASCADE
);


CREATE TABLE Thesis (
    item_id INT PRIMARY KEY,
    supervisor VARCHAR(100),
    university VARCHAR(100),
    FOREIGN KEY (item_id) REFERENCES LibraryItem(item_id) ON DELETE CASCADE
);


CREATE TABLE Magazine (
    item_id INT PRIMARY KEY,
    publisher VARCHAR(100),
    issue INT,
    FOREIGN KEY (item_id) REFERENCES LibraryItem(item_id) ON DELETE CASCADE
);

CREATE TABLE ReferenceBook (
    item_id INT PRIMARY KEY,
    subject VARCHAR(100),
    edition VARCHAR(50),
    FOREIGN KEY (item_id) REFERENCES LibraryItem(item_id) ON DELETE CASCADE
);

CREATE TABLE Operations (
    operation_id INT AUTO_INCREMENT PRIMARY KEY,
    borrow_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE,
    item_id INT NOT NULL,
    user_id INT NOT NULL,
    FOREIGN KEY (item_id) REFERENCES LibraryItem(item_id),
    FOREIGN KEY (user_id) REFERENCES User(user_id)
);