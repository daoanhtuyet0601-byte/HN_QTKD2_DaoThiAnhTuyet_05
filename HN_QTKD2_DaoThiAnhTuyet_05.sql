create database AirlineManagement;
use AirlineManagement;
create table Passengers(
	Passengers_Id VARCHAR(10) primary key,
	FullName VARCHAR(100) not null,
	PassportNumber VARCHAR(20) unique, 
	Nationality VARCHAR(50) default 'Viet Nam'
);
create table Flight(
	Flight_Id VARCHAR(10) primary key,
	DepartureCity VARCHAR(50) not null, 
	ArrivalCity VARCHAR(50) not null, 
	FlightDate DATE,
	FlightTime TIME
);
CREATE TABLE Ticket(
    Passengers_Id VARCHAR(10),
    Flight_Id VARCHAR(10),
    Class ENUM('PhoThong', 'ThuongGia') DEFAULT 'PhoThong',
    Price DECIMAL(15,2),
    PRIMARY KEY (Passengers_Id, Flight_Id),
    FOREIGN KEY (Passengers_Id) REFERENCES Passengers(Passengers_Id),
    FOREIGN KEY (Flight_Id) REFERENCES Flight(Flight_Id)
);

-- 2.Thêm dữ liệu
INSERT INTO Passengers (Passengers_Id, FullName, PassportNumber, Nationality)
VALUES 
('HK01', 'Nguyen Van Hung', 'B1234567', 'Viet Nam'),
('HK02', 'John Smith', 'C9876543', 'USA'),
('HK03', 'Tran Thi Mai', 'B2345678', 'Viet Nam'),
('HK04', 'Lee Min Ho', 'K1122334', 'Korea'),
('HK05', 'Pham Van Tuan', 'B3456789', 'Viet Nam');
INSERT INTO Flight (Flight_Id,DepartureCity,ArrivalCity,FlightDate,FlightTime)
VALUES
('VN100', 'Ha Noi', 'Da Nang', '2023-10-20', '08:00:00'),
('VN200', 'Ho Chi Minh', 'Ha Noi', '2023-10-21', '14:30:00'),
('VJ300', 'Ha Noi', 'Tokyo', '2023-10-22', '23:00:00');
INSERT INTO Ticket
VALUES
('HK01', 'VN100', 'PhoThong', '1500000'),
('HK01', 'VN200', 'ThuongGia', '3000000'),
('HK02', 'VN100', 'PhoThong', '1500000'),
('HK03', 'VN200', 'PhoThong', '1200000'),
('HK03', 'VJ300', 'PhoThong', '5000000'),
('HK04', 'VJ300', 'ThuongGia', '10000000'),
('HK05', 'VN100', 'PhoThong', '1400000');


-- 3.Cập nhật dữ liệu
UPDATE Flight
SET FlightTime = '09:00:00'
WHERE Flight_Id = 'VN100';

UPDATE Ticket
SET Price = Price + 500000
WHERE Passengers_Id = 'HK04' AND Flight_Id = 'VJ300';

DELETE FROM Ticket
WHERE Passengers_Id = 'HK02' AND Flight_Id = 'VN100';

-- 4. Truy vấn cơ bản
SELECT Passengers_Id, FullName
FROM Passengers
WHERE Nationality = 'Viet Nam';

SELECT Flight_Id, ArrivalCity
FROM Flight
WHERE ArrivalCity = 'Ha Noi';

SELECT Passengers_Id, Flight_Id, Price
FROM Ticket
WHERE Class = 'ThuongGia';

SELECT *
FROM Flight
WHERE FlightDate < '2023-10-22';

-- 5.Truy vấn nâng cao




