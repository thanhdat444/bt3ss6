CREATE DATABASE bai3_db;

USE bai3_db;

CREATE TABLE Users(
	user_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100)
);

CREATE TABLE Bookings(
	booking_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    status VARCHAR(100),
    
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

INSERT INTO Users (name) VALUES
('User A'),
('User B'),
('User C');

INSERT INTO Bookings (user_id, status) 
VALUES
(1,'CANCELLED'),(1,'CANCELLED'),(1,'CANCELLED'),
(1,'CANCELLED'),(1,'CANCELLED'),(1,'CANCELLED'),
(1,'COMPLETED'),(1,'COMPLETED'),(1,'PENDING'),(1,'COMPLETED'),

(2,'CANCELLED'),(2,'CANCELLED'),(2,'COMPLETED'),
(2,'COMPLETED'),(2,'PENDING'),(2,'COMPLETED'),
(2,'COMPLETED'),(2,'COMPLETED'),(2,'COMPLETED'),(2,'COMPLETED'),

(3,'CANCELLED'),(3,'CANCELLED'),(3,'CANCELLED'),
(3,'COMPLETED');

SELECT user_id, COUNT(*) total_bookings,
SUM(CASE
		WHEN status = 'CANCELLED' THEN 1
        ELSE 0
	END) AS cancelled_count
FROM Bookings
GROUP BY user_id
HAVING COUNT(*) >= 10
AND SUM(CASE
		WHEN status = 'CANCELLED' THEN 1
        ELSE 0
	END) > 5;