
CREATE DATABASE CinemaManagement;
USE CinemaManagement;
	
    -- 1 -- 
-- Bảng Movies
CREATE TABLE Movies (
Movield VARCHAR(10) PRIMARY KEY,
MovieTitle VARCHAR(100) NOT NULL,
Genre VARCHAR(50),
Duration INT
);

-- Bảng Customers
CREATE TABLE Customers (
CustomerId VARCHAR(10) PRIMARY KEY,
FullName VARCHAR(100) NOT NULL,
PhoneNumber VARCHAR(15) UNIQUE,
BirthYear INT
);

-- Bảng Tickets 
CREATE TABLE Tickets (
Movield VARCHAR(10),
CustomerId VARCHAR(10),
ShowDate DATE,
Price DECIMAL(10, 2),
PRIMARY KEY (Movield, CustomerId),
FOREIGN KEY (Movield) REFERENCES Movies(Movield),
FOREIGN KEY (CustomerId) REFERENCES Customers(CustomerId)
);



-- câu 2 
-- 1.
INSERT INTO Movies (Movield, MovieTitle, Genre, Duration) VALUES
('P01', 'ATicketsngers: Endgame', 'Hanh Dong', 180),
('P02', 'The Notebook', 'Tinh Cam', 120),
('P03', 'Spider-Man: No Way Home', 'Hanh Dong', 150);

-- 2.
INSERT INTO Customers (CustomerId, FullName, PhoneNumber, BirthYear) VALUES
('KH01', 'Nguyen Van Tuan', '0912345678', 1995),
('KH02', 'Tran Thi Hoa', '0923456789', 2000),
('KH03', 'Le Van Nam', '0934567890', 1998),
('KH04', 'Pham Thi Lan', '0945678901', 2002),
('KH05', 'Hoang Van Binh', '0956789012', 1990);

-- 3.
INSERT INTO Tickets (Movield, CustomerId, ShowDate, Price) VALUES
('P01', 'KH01', '2023-11-01', 100000),
('P01', 'KH02', '2023-11-01', 100000),
('P02', 'KH01', '2023-11-02', 80000),
('P03', 'KH02', '2023-11-03', 90000),
('P03', 'KH03', '2023-11-03', 90000),
('P01', 'KH04', '2023-11-05', 100000),
('P02', 'KH05', '2023-11-06', 80000);


-- câu 3
-- 1.
UPDATE Movies
SET Duration = 130
WHERE Movield = 'P02';

-- 2. 
UPDATE Tickets
SET Price = 50000
WHERE Movield = 'P02' AND CustomerId = 'KH01';

-- 3. 
DELETE FROM Tickets
WHERE Movield = 'P02' AND CustomerId = 'KH05';



-- câu 4 
-- 1. 
SELECT Movield, MovieTitle
FROM Movies
WHERE Genre = 'Hanh Dong';

-- 2. 
SELECT FullName, PhoneNumber
FROM Customers
WHERE BirthYear > 2000;

-- 3. 
SELECT Movield, CustomerId, ShowDate
FROM Tickets
WHERE Price >= 100000;

-- 4. 
SELECT *
FROM Customersy
WHERE FullName LIKE '%Van%';

-- 5. 
SELECT *
FROM Tickets
ORDER BY ShowDate ASC;

-- 6. 
SELECT *
FROM Movies
ORDER BY Duration DESC
LIMIT 1;


-- câu 5 
-- 1.
SELECT
m.Movield,
m.MovieTitle,
COALESCE(SUM(t.Price), 0) AS TongDoanhThu
FROM Movies m
LEFT JOIN Tickets t ON m.Movield = t.Movield
GROUP BY m.Movield, m.MovieTitle
ORDER BY TongDoanhThu DESC;

-- 2.
SELECT 
ShowDate,
COUNT(DISTINCT CustomerId) AS SoLuongKhach
FROM Tickets
GROUP BY ShowDate
ORDER BY ShowDate;

-- 3 
SELECT
m.Movield,
m.MovieTitle,
COUNT(t.Movield) AS SoVeDaBan
FROM Movies m

