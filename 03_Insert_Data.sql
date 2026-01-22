USE RoomRestDB;

SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE reservation;
TRUNCATE TABLE room;
TRUNCATE TABLE staff;
TRUNCATE TABLE customer;
SET FOREIGN_KEY_CHECKS = 1;

-- Insert sample customers
INSERT INTO customer (FirstName, LastName, Email, Phone, Password)
VALUES
('Orhan','Eren','orhan1@gmail.com','5359641871','pass123'),
('Eren','Karabiyik','eren1@gmail.com','5359641877','pass456');

-- Insert sample staff
INSERT INTO staff (FirstName, LastName, Role)
VALUES
('Orhan','Karabiyik','Receptionist');

-- Insert sample rooms
INSERT INTO room (RoomNumber, RoomType, Capacity, Price)
VALUES
('101','Single',1,80),
('102','Double',2,120),
('201','Suite',4,250);

-- Insert sample reservation
INSERT INTO reservation (CustomerID, RoomID, StaffID, CheckInDate, CheckOutDate, Status)
VALUES
(1, 2, 1, '2025-01-10', '2025-01-15', 'Pending');
