USE RoomRestDB;

-- Subquery: find reservations made by customers with a specific last name
SELECT *
FROM reservation
WHERE CustomerID IN (
    SELECT CustomerID
    FROM customer
    WHERE LastName = 'Eren'
);
