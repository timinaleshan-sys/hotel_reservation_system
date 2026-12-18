INSERT IGNORE INTO Guest (GuestID, FirstName, LastName, Email, PhoneNumber)
VALUES
(1, 'Amina', 'Okafor', 'amina.okafor@example.com', '+49-151-23456789'),
(2, 'Lukas', 'Meyer', 'lukas.meyer@example.com', '+49-172-98765432'),
(3, 'Sofia', 'Rossi', 'sofia.rossi@example.com', '+39-333-4567890'),
(4, 'David', 'Kim', 'david.kim@example.com', '+1-415-8901234'),
(5, 'Hannah', 'Weber', 'hannah.weber@example.com', '+49-160-11223344'),
(6, 'Mateo', 'Silva', 'mateo.silva@example.com', '+34-612-345678'),
(7, 'Chloe', 'Dubois', 'chloe.dubois@example.com', '+33-6-98765432'),
(8, 'Noah', 'Patel', 'noah.patel@example.com', '+44-7700-900123');

;
INSERT IGNORE INTO Room (RoomID, RoomNumber, RoomType, PricePerNight, AvailabilityStatus)
VALUES
(101, '101', 'Single', 85, 'Available'),
(102, '102', 'Single', 85, 'Occupied'),
(103, '103', 'Double', 130, 'Available'),
(104, '104', 'Double', 130, 'Maintenance'),
(105, '105', 'Twin', 125, 'Available'),
(201, '201', 'Double', 135, 'Occupied'),
(202, '202', 'Twin', 130, 'Available'),
(203, '203', 'Deluxe', 180, 'Available');
;
INSERT IGNORE INTO Booking (BookingID, GuestID, RoomID, CheckInDate, CheckOutDate, BookingStatus)
VALUES 
(1001, 1, 101, '2026-12-01', '2026-12-04', 'Completed'),
(1002, 2, 102, '2026-12-02', '2026-12-05', 'Completed'),
(1003, 3, 103, '2026-12-03', '2026-12-06', 'Completed'),
(1004, 4, 104, '2026-12-05', '2026-12-08', 'Completed'),
(1005, 5, 105, '2026-12-06', '2026-12-07', 'Cancelled'),
(1006, 6, 201, '2026-12-08', '2026-12-12', 'Arrived'),
(1007, 7, 202, '2026-12-09', '2026-12-11', 'Arrived'),
(1008, 8, 203, '2026-12-09', '2026-12-13', 'Arrived');

;
INSERT IGNORE INTO Payment (PaymentID, BookingID, PaymentAmount, PaymentStatus)
VALUES
(5001, 1001, 255, 'Paid'),
(5002, 1002, 390, 'Paid'),
(5003, 1003, 720, 'Paid'),
(5004, 1004, 405, 'Paid'),
(5005, 1005, 125, 'Refunded'),
(5006, 1006, 720, 'Paid'),
(5007, 1007, 480, 'Paid'),
(5008, 1008, 840, 'Paid')
;