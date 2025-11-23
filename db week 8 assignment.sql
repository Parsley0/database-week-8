CREATE DATABASE IF NOT EXISTS LibraryManagementSystem;
USE LibraryManagementSystem;

CREATE TABLE Categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Authors (
    author_id INT PRIMARY KEY AUTO_INCREMENT,
    author_name VARCHAR(100) NOT NULL,
    birth_year INT
);

CREATE TABLE Books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL,
    isbn VARCHAR(20) UNIQUE,
    published_year INT,
    category_id INT,
    stock_quantity INT DEFAULT 0 CHECK (stock_quantity >= 0),
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

CREATE TABLE BookAuthors (
    book_id INT,
    author_id INT,
    PRIMARY KEY (book_id, author_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id) ON DELETE CASCADE,
    FOREIGN KEY (author_id) REFERENCES Authors(author_id) ON DELETE CASCADE
);

CREATE TABLE Members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    join_date DATE NOT NULL
);

CREATE TABLE MemberDetails (
    member_id INT PRIMARY KEY,
    address VARCHAR(255),
    phone_number VARCHAR(20),
    FOREIGN KEY (member_id) REFERENCES Members(member_id) ON DELETE CASCADE
);

CREATE TABLE Loans (
    loan_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT,
    member_id INT,
    loan_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
);

INSERT INTO Categories (category_name) VALUES ('Fiction'), ('Science'), ('History');
INSERT INTO Authors (author_name) VALUES ('George Orwell'), ('Carl Sagan');
INSERT INTO Books (title, category_id, stock_quantity) VALUES ('1984', 1, 5), ('Cosmos', 2, 3);
INSERT INTO BookAuthors (book_id, author_id) VALUES (1, 1), (2, 2);
INSERT INTO Members (first_name, last_name, email, join_date) VALUES ('John', 'Doe', 'john@example.com', '2023-01-15');
INSERT INTO MemberDetails (member_id, address, phone_number) VALUES (1, '123 Library Lane', '555-0199');
INSERT INTO Loans (book_id, member_id, loan_date, due_date) VALUES (1, 1, '2023-10-01', '2023-10-15');