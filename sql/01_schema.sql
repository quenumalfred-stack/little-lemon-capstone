-- Dedicated capstone schema; does not drop existing databases.
CREATE DATABASE IF NOT EXISTS LittleLemonCapstone;
USE LittleLemonCapstone;
CREATE TABLE Customers(CustomerID INT PRIMARY KEY, FullName VARCHAR(150) NOT NULL, Email VARCHAR(254), Phone VARCHAR(40));
CREATE TABLE Staff(StaffID INT PRIMARY KEY, FullName VARCHAR(150) NOT NULL, Role VARCHAR(60), Salary DECIMAL(12,2));
CREATE TABLE RestaurantTables(TableNumber INT PRIMARY KEY, Capacity INT NOT NULL CHECK(Capacity>0));
-- BookingDate + table uniquely identify a daily reservation in this exercise.
CREATE TABLE Bookings(BookingID INT PRIMARY KEY AUTO_INCREMENT, BookingDate DATE NOT NULL, TableNumber INT NOT NULL, CustomerID INT NOT NULL,
 UNIQUE KEY uq_table_date(TableNumber,BookingDate), FOREIGN KEY(TableNumber) REFERENCES RestaurantTables(TableNumber), FOREIGN KEY(CustomerID) REFERENCES Customers(CustomerID));
CREATE TABLE MenuItems(ItemID INT PRIMARY KEY, ItemName VARCHAR(150) NOT NULL, Category VARCHAR(60), Price DECIMAL(10,2) NOT NULL CHECK(Price>=0));
CREATE TABLE Menus(MenuID INT PRIMARY KEY, MenuName VARCHAR(100) NOT NULL, Cuisine VARCHAR(80));
CREATE TABLE MenuContents(MenuID INT NOT NULL, ItemID INT NOT NULL, PRIMARY KEY(MenuID,ItemID), FOREIGN KEY(MenuID) REFERENCES Menus(MenuID), FOREIGN KEY(ItemID) REFERENCES MenuItems(ItemID));
CREATE TABLE Orders(OrderID INT PRIMARY KEY, OrderDate DATE NOT NULL, Quantity INT NOT NULL CHECK(Quantity>0), TotalCost DECIMAL(12,2) NOT NULL CHECK(TotalCost>=0), CustomerID INT NOT NULL, MenuID INT NOT NULL, BookingID INT, StaffID INT,
 FOREIGN KEY(CustomerID) REFERENCES Customers(CustomerID), FOREIGN KEY(MenuID) REFERENCES Menus(MenuID), FOREIGN KEY(BookingID) REFERENCES Bookings(BookingID) ON DELETE SET NULL, FOREIGN KEY(StaffID) REFERENCES Staff(StaffID));
CREATE TABLE OrderDeliveryStatus(DeliveryID INT PRIMARY KEY, OrderID INT NOT NULL UNIQUE, DeliveryDate DATE, Status VARCHAR(40), FOREIGN KEY(OrderID) REFERENCES Orders(OrderID));
CREATE VIEW OrdersView AS SELECT OrderID,Quantity,TotalCost FROM Orders WHERE Quantity>2;
CREATE VIEW CustomerOrders AS SELECT c.CustomerID,c.FullName,o.OrderID,o.TotalCost,m.MenuName FROM Customers c JOIN Orders o USING(CustomerID) JOIN Menus m USING(MenuID);
