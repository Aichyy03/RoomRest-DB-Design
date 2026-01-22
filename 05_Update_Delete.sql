USE RoomRestDB;

-- Show current reservation record
SELECT * FROM reservation;

-- UPDATE: change reservation status
UPDATE reservation
SET Status = 'Confirmed'
WHERE ReservationID = 1;

-- Verify update
SELECT * FROM reservation;

INSERT INTO reservation (CustomerID, RoomID, StaffID, CheckInDate, CheckOutDate, Status)
VALUES (1, 2, 1, '2025-01-10', '2025-01-15', 'Pending');
