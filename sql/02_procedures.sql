USE LittleLemonCapstone;
DELIMITER $$
CREATE PROCEDURE GetMaxQuantity()
BEGIN SELECT MAX(Quantity) AS MaxQuantity FROM Orders; END$$
CREATE PROCEDURE ManageBooking(IN pDate DATE, IN pTable INT)
BEGIN
 SELECT CASE WHEN EXISTS(SELECT 1 FROM Bookings WHERE BookingDate=pDate AND TableNumber=pTable)
 THEN CONCAT('Table ',pTable,' is already booked') ELSE CONCAT('Table ',pTable,' is available') END AS BookingStatus;
END$$
CREATE PROCEDURE AddBooking(IN pID INT,IN pCustomer INT,IN pTable INT,IN pDate DATE)
BEGIN
 DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
 START TRANSACTION;
 INSERT INTO Bookings(BookingID,CustomerID,TableNumber,BookingDate) VALUES(pID,pCustomer,pTable,pDate);
 COMMIT;
 SELECT 'New booking added' AS Confirmation;
END$$
CREATE PROCEDURE UpdateBooking(IN pID INT,IN pDate DATE)
BEGIN
 DECLARE affected INT;
 DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
 START TRANSACTION;
 -- Check existence before updating; the unique index rejects date conflicts.
 SELECT COUNT(*) INTO affected FROM Bookings WHERE BookingID=pID;
 IF affected=0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Booking not found'; END IF;
 UPDATE Bookings SET BookingDate=pDate WHERE BookingID=pID;
 COMMIT;
 SELECT CONCAT('Booking ',pID,' updated') AS Confirmation;
END$$
CREATE PROCEDURE CancelBooking(IN pID INT)
BEGIN
 DECLARE affected INT;
 DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
 START TRANSACTION;
 DELETE FROM Bookings WHERE BookingID=pID;
 SET affected=ROW_COUNT();
 IF affected=0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Booking not found'; END IF;
 COMMIT;
 SELECT CONCAT('Booking ',pID,' cancelled') AS Confirmation;
END$$
DELIMITER ;
-- The unique index is the authoritative concurrency safeguard against duplicate
-- daily table reservations. ManageBooking is advisory; AddBooking enforces it.
