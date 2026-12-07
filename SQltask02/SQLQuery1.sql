CREATE DATABASE RestaurantDB;

USE RestaurantDB;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FullName VARCHAR(100),
    Phone VARCHAR(20),
    Address VARCHAR(200)
);

CREATE TABLE Restaurants (
    RestaurantID INT PRIMARY KEY ,
    RestaurantName VARCHAR(100),
    Location VARCHAR(100),
    Phone VARCHAR(10)
);

CREATE TABLE MenuItems (
    MenuItemID INT PRIMARY KEY ,
    RestaurantID INT,
    ItemName VARCHAR(100),
    Price DECIMAL(10,2),
    Category VARCHAR(50),

    FOREIGN KEY (RestaurantID)
    REFERENCES Restaurants(RestaurantID)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    RestaurantID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    OrderStatus VARCHAR(20),

    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID),

    FOREIGN KEY (RestaurantID)
    REFERENCES Restaurants(RestaurantID)
);

CREATE TABLE OrderItem (
    OrderID INT,
    MenuItemID INT,
    Quantity INT,

        PRIMARY KEY (OrderID, MenuItemID),


    FOREIGN KEY (OrderID)
    REFERENCES Orders(OrderID),

    FOREIGN KEY (MenuItemID)
    REFERENCES MenuItems(MenuItemID)
);

INSERT INTO Customers
VALUES
(1, 'Ahmad Ali', '0791234567', 'Amman'),
(2, 'Mohammad Khaled', '0782345678', 'Irbid'),
(3, 'Sara Ahmad', '0773456789', 'Ajloun'),
(4, 'Omar Hassan', '0794567890', 'Zarqa'),
(5, 'Lina Samir', '0785678901', 'Amman');

INSERT INTO Restaurants
VALUES
(1, 'Pizza House', 'Amman', '065551111'),
(2, 'Burger King', 'Irbid', '026662222'),
(3, 'Italian Restaurant', 'Ajloun', '026663333');

INSERT INTO MenuItems
VALUES
(1, 1, 'Margherita Pizza', 8.00, 'Pizza'),
(2, 1, 'Pepperoni Pizza', 7.00, 'Pizza'),
(3, 1, 'Chicken Pizza', 10.00, 'Pizza'),
(4, 1, 'French Fries', 3.00, 'Sides'),

(5, 2, 'Beef Burger', 12.00, 'Burger'),
(6, 2, 'Chicken Burger', 9.00, 'Burger'),
(7, 2, 'Cheese Burger', 11.00, 'Burger'),
(8, 2, 'Soft Drink', 2.00, 'Drinks'),

(9, 3, 'Pasta Alfredo', 11.00, 'Pasta'),
(10, 3, 'Lasagna', 13.00, 'Pasta'),
(11, 3, 'Caesar Salad', 6.00, 'Salad'),
(12, 3, 'Garlic Bread', 4.00, 'Sides');

INSERT INTO Orders
VALUES
(1, 1, 1, '2025-12-01', 15.00, 'Delivered'),
(2, 2, 2, '2025-12-02', 24.00, 'Pending'),
(3, 3, 1, '2025-12-03', 26.00, 'Preparing'),
(4, 4, 3, '2025-12-04', 23.00, 'Delivered'),
(5, 5, 2, '2025-12-05', 9.00, 'Cancelled');

INSERT INTO OrderItem
VALUES
( 1, 1, 1),
( 1, 2, 1),

( 2, 5, 2),

( 3, 3, 2),
( 3, 4, 2),

( 4, 9, 1),
( 4, 11, 2),

( 5, 6, 1);

SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM Restaurants;

SELECT * FROM MenuItems;



SELECT * FROM OrderItem;


SELECT
MenuItems.ItemName,
Restaurants.RestaurantName
FROM MenuItems
INNER JOIN Restaurants
ON Restaurants.RestaurantID =MenuItems.RestaurantID;



SELECT
MenuItems.ItemName,
Restaurants.RestaurantName
FROM MenuItems
Left JOIN Restaurants
ON Restaurants.RestaurantID =MenuItems.RestaurantID;

SELECT
MenuItems.ItemName,
Restaurants.RestaurantName
FROM MenuItems
Right JOIN Restaurants
ON Restaurants.RestaurantID =MenuItems.RestaurantID;

SELECT
MenuItems.ItemName,
Restaurants.RestaurantName
FROM MenuItems
Full outer JOIN Restaurants
ON Restaurants.RestaurantID =MenuItems.RestaurantID;

SELECT *
FROM Orders
WHERE TotalAmount > (
    SELECT AVG(TotalAmount)
    FROM Orders
);


SELECT *
FROM Restaurants
WHERE RestaurantID IN (
    SELECT RestaurantID
    FROM Orders
);

SELECT
    Customers.CustomerID,
    Customers.FullName,
    Orders.OrderID,
    Orders.TotalAmount,
    Orders.OrderDate
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;

DELETE FROM OrderItem;

DELETE FROM Orders;

INSERT INTO Orders
VALUES
(1, 1, 1, '2025-12-01', 15.00, 'Delivered'),
(2, 2, 2, '2025-12-02', 24.00, 'Pending'),
(3, 3, 1, '2025-12-03', 26.00, 'Preparing'),
(4, 4, 3, '2025-12-04', 23.00, 'Delivered'),
(5, 5, 2, '2025-12-05', 9.00, 'Cancelled'),

(6, 1, 1, '2025-12-06', 18.00, 'Delivered'),
(7, 1, 2, '2025-12-07', 22.00, 'Delivered'),
(8, 2, 2, '2025-12-08', 15.00, 'Pending'),
(9, 3, 1, '2025-12-09', 30.00, 'Delivered'),
(10, 3, 3, '2025-12-10', 25.00, 'Preparing'),
(11, 3, 3, '2025-12-11', 19.00, 'Delivered'),
(12, 4, 3, '2025-12-12', 12.00, 'Pending');

SELECT * FROM Customers;
SELECT * FROM Orders;


-- start final task Q1 date 12/7

SELECT
    Customers.FullName AS CustomerName,
    COUNT(Orders.OrderID) AS NumberOfOrders
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID
GROUP BY Customers.CustomerID, Customers.FullName
ORDER BY NumberOfOrders DESC;


--Q2
SELECT
    Customers.FullName AS CustomerName,
    COUNT(Orders.OrderID) AS NumberOfOrders
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID
GROUP BY Customers.CustomerID, Customers.FullName
HAVING COUNT(Orders.OrderID) > 3;

--Q3
SELECT
    Customers.FullName AS CustomerName,
    sum(OrderItem.Quantity * MenuItems.Price) AS totalspent
FROM Customers
Inner JOIN Orders
ON Customers.CustomerID = Orders.CustomerID

INNER JOIN OrderItem
ON Orders.OrderID = OrderItem.OrderID

INNER JOIN MenuItems
ON OrderItem.MenuItemID = MenuItems.MenuItemID

GROUP BY Customers.CustomerID, Customers.FullName
HAVING sum(OrderItem.Quantity * MenuItems.Price) > 50 ;

--Q4

SELECT
    MenuItems.ItemName AS MenuItemName,
    SUM(OrderItem.Quantity) AS TotalQuantitySold

FROM MenuItems

INNER JOIN OrderItem
ON MenuItems.MenuItemID = OrderItem.MenuItemID

GROUP BY
    MenuItems.MenuItemID,
    MenuItems.ItemName

ORDER BY TotalQuantitySold DESC;