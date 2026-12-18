CREATE DATABASE IF NOT EXISTS HotelReservation ;
USE HotelReservation;

CREATE TABLE IF NOT EXISTS Guest (
    GuestID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    PhoneNumber VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS Room (
    RoomID INT PRIMARY KEY,
    RoomNumber VARCHAR(10),
    RoomType VARCHAR(50),
    PricePerNight DECIMAL(10, 2),
    AvailabilityStatus VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS Booking (
    BookingID INT PRIMARY KEY,
    GuestID INT,
    RoomID INT,
    CheckInDate DATE,
    CheckOutDate DATE,
    BookingStatus VARCHAR(20),
    FOREIGN KEY (GuestID) REFERENCES Guest(GuestID),
    FOREIGN KEY (RoomID) REFERENCES Room(RoomID)
);

CREATE TABLE IF NOT EXISTS Payment (
    PaymentID INT PRIMARY KEY,
    BookingID INT,
    PaymentAmount DECIMAL(10, 2),
    PaymentStatus VARCHAR(20),
    FOREIGN KEY (BookingID) REFERENCES Booking(BookingID)
);

