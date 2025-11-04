
INSERT INTO user (name) VALUES
('Alice Johnson'),
('Bob Smith'),
('Charlie Brown'),
('Diana Evans'),
('Edward Lee');

INSERT INTO LibraryItem (title, author, publication_year, status) VALUES
('The Silent Forest', 'John Green', 2010, 'EXIST'),
('Advanced Physics', 'Albert Newton', 2015, 'EXIST'),
('History of AI', 'Ada Lovelace', 2020, 'EXIST'),
('Modern Poetry', 'William Blake', 2018, 'EXIST'),
('Database Systems', 'Jim Gray', 2012, 'EXIST'),
('Genetics Basics', 'Charles Darwin', 2005, 'EXIST'),
('Quantum Mechanics', 'Richard Feynman', 1995, 'EXIST'),
('World War II Analysis', 'Winston Churchill', 2017, 'EXIST'),
('Machine Learning Intro', 'Andrew Ng', 2021, 'EXIST'),
('Oceanography Guide', 'Jacques Cousteau', 2011, 'EXIST'),
('Monthly Tech', 'Tech Press', 2024, 'EXIST'),
('Fashion Trends', 'Vogue', 2023, 'EXIST'),
('Sports Weekly', 'ESPN', 2024, 'EXIST'),
('Nature Magazine', 'Nature Pub.', 2022, 'EXIST'),
('Civil Engineering Thesis', 'Dr. Smith', 2020, 'EXIST'),
('AI Ethics Thesis', 'Prof. Turing', 2021, 'EXIST'),
('Reference Chemistry', 'IUPAC', 2016, 'EXIST'),
('Reference Mathematics', 'Euler', 2014, 'EXIST'),
('Reference Medicine', 'WHO', 2019, 'EXIST'),
('Reference Biology', 'Watson & Crick', 2013, 'EXIST');

-- Books (1–9)
INSERT INTO Book (item_id, genre, page) VALUES
(1, 'Fiction', 320),
(2, 'Science', 450),
(3, 'Technology', 300),
(4, 'Poetry', 150),
(5, 'Computer Science', 600),
(6, 'Biology', 280),
(7, 'Physics', 520),
(8, 'History', 410),
(9, 'AI', 350);

-- Magazines (10–14)
INSERT INTO Magazine (item_id, publisher, issue) VALUES
(10, 'Oceanic Press', 5),
(11, 'Tech Press', 12),
(12, 'Vogue', 30),
(13, 'ESPN', 18),
(14, 'Nature Pub.', 44);

-- Theses (15–16)
INSERT INTO Thesis (item_id, supervisor, university) VALUES
(15, 'Dr. Smith', 'MIT'),
(16, 'Prof. Turing', 'Stanford');

-- Reference Books (17–20)
INSERT INTO ReferenceBook (item_id, subject, edition) VALUES
(17, 'Chemistry', '3rd'),
(18, 'Mathematics', '2nd'),
(19, 'Medicine', '5th'),
(20, 'Biology', '1st');

