SHOW TABLES;

SELECT *
FROM Room ;

-- where

SELECT *
FROM Room 
WHERE AvailabilityStatus = 'Available';

SELECT *
FROM Room 
WHERE PricePerNight > 150 ;

SELECT *
FROM Payment
WHERE PaymentStatus = 'Unpaid' ;

-- Order by

SELECT *
FROM Room
ORDER BY PricePerNight ASC ;

SELECT *
FROM Guest
ORDER BY FirstName DESC ;

-- Updating

UPDATE Room
SET PricePerNight = 95.00
WHERE RoomID = 101 ;

UPDATE Booking
SET BookingStatus = 'confirmed'
WHERE BookingID = 1003 ;

DELETE FROM Guest
WHERE GuestID = 7;

SELECT *
FROM Guest ;

-- join

SELECT 
    Guest.GuestID,
    Guest.FirstName,
    Guest.LastName,
    COUNT(Booking.BookingID) AS TotalReservations 
FROM Guest
LEFT JOIN Booking
ON Guest.GuestID = Booking.GuestID
GROUP BY
    Guest.GuestID,
    Guest.FirstName,
    Guest.LastName
;
SELECT
    SUM(PaymentAmount) AS TotalRevenue
FROM Payment;

SELECT
    Guest.FirstName,
    Guest.LastName,
    Booking.BookingID,
    Room.RoomNumber,
    Room.RoomType,
    Room.PricePerNight,
    Booking.CheckInDate,
    Booking.CheckOutDate,
    Booking.BookingStatus
FROM Guest
INNER JOIN Booking
ON Guest.GuestID = Booking.GuestID
INNER JOIN Room
ON Booking.RoomID = Room.RoomID;

-- filtering
SELECT *
FROM Booking
WHERE CheckInDate BETWEEN '2026-01-01' AND '2026-12-31';

-- trigger

DELIMITER //

CREATE TRIGGER before_booking
BEFORE INSERT ON Booking
FOR EACH ROW
BEGIN
    SET NEW.CheckInDate = CURRENT_DATE();
END //

DELIMITER ;