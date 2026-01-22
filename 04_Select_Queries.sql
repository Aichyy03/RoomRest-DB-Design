USE RoomRestDB;

-- Select all records from tables
SELECT * FROM customer;
SELECT * FROM staff;
SELECT * FROM room;
SELECT * FROM reservation;

-- Filtering with WHERE
SELECT * FROM room
WHERE Price > 100;

-- Sorting with ORDER BY
SELECT * FROM room
ORDER BY Price DESC;

SELECT CustomerID, FirstName, LastName, Email, Phone
FROM customer;

-- Select reservation details together with customer and room information
SELECT
    r.ReservationID,
    c.FirstName,
    c.LastName,
    rm.RoomNumber,
    rm.RoomType,
    rm.Price,
    r.CheckInDate,
    r.CheckOutDate,
    r.Status
FROM reservation r
JOIN customer c ON r.CustomerID = c.CustomerID
JOIN room rm ON r.RoomID = rm.RoomID;

