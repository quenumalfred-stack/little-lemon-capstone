USE LittleLemonCapstone;
-- Synthetic test fixtures, not the course analytics workbook.
INSERT INTO Customers VALUES(1,'Test Customer One',NULL,NULL),(2,'Test Customer Two',NULL,NULL);
INSERT INTO RestaurantTables VALUES(1,2),(2,4);
INSERT INTO Menus VALUES(1,'Lunch','Mediterranean');
INSERT INTO MenuItems VALUES(1,'Greek Salad','Main',15);
INSERT INTO MenuContents VALUES(1,1);
INSERT INTO Bookings(BookingID,BookingDate,TableNumber,CustomerID) VALUES(1,'2026-12-01',1,1);
INSERT INTO Orders(OrderID,OrderDate,Quantity,TotalCost,CustomerID,MenuID,BookingID) VALUES(1,'2026-12-01',3,45,1,1,1);
