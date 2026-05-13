CREATE DATABASE Shop;
GO

USE Shop;

CREATE TABLE Customers
(
    Id INT IDENTITY PRIMARY KEY,
    FirstName NVARCHAR(30),
    LastName NVARCHAR(30)
);

CREATE TABLE Orders
(
    Id INT IDENTITY PRIMARY KEY,
    CustomerId INT REFERENCES Customers(Id),
    OrderDate DATE,
    TotalAmount MONEY
);

CREATE TABLE Products
(
    Id INT IDENTITY PRIMARY KEY,
    ProductName NVARCHAR(50),
    Price MONEY
);

CREATE TABLE OrderProducts
(
    OrderId INT,
    ProductId INT,
    Quantity INT
);

INSERT INTO Customers VALUES
('Ivan', 'Petrov'),
('Anna', 'Ivanova'),
('Oleg', 'Sidorov'),
('Maria', 'Black');

INSERT INTO Products VALUES
('Phone', 500),
('Laptop', 1000),
('Mouse', 50),
('Keyboard', 80),
('Monitor', 300);

INSERT INTO Orders VALUES
(1, '2025-01-10', 550),
(1, '2025-01-15', 1000),
(2, '2025-01-20', 350),
(3, '2025-02-01', 80);

INSERT INTO OrderProducts VALUES
(1, 1, 1),
(1, 3, 1),
(2, 2, 1),
(3, 5, 1),
(3, 3, 1),
(4, 4, 1);

-- 1
SELECT FirstName, COUNT(Orders.Id) AS OrdersCount
FROM Customers, Orders
WHERE Customers.Id = Orders.CustomerId
GROUP BY FirstName
HAVING COUNT(Orders.Id) > 1;

-- 2
SELECT TOP 5 ProductName, SUM(Quantity) AS TotalSales
FROM Products, OrderProducts
WHERE Products.Id = OrderProducts.ProductId
GROUP BY ProductName
ORDER BY TotalSales;

-- 3
SELECT FirstName, SUM(Quantity) AS TotalProducts
FROM Customers, Orders, OrderProducts
WHERE Customers.Id = Orders.CustomerId
AND Orders.Id = OrderProducts.OrderId
GROUP BY FirstName;

-- 4
SELECT TOP 3 FirstName, AVG(Price) AS AvgPrice
FROM Customers, Orders, OrderProducts, Products
WHERE Customers.Id = Orders.CustomerId
AND Orders.Id = OrderProducts.OrderId
AND Products.Id = OrderProducts.ProductId
GROUP BY FirstName
ORDER BY AvgPrice;

-- 5
SELECT FirstName
FROM Customers
WHERE Id NOT IN
(
    SELECT CustomerId
    FROM Orders
);

-- 6
SELECT FirstName, COUNT(Orders.Id) AS OrdersCount
FROM Customers, Orders
WHERE Customers.Id = Orders.CustomerId
AND MONTH(OrderDate) = 1
GROUP BY FirstName;

-- 7
SELECT ProductName, MAX(Quantity) AS MaxQuantity
FROM Products, OrderProducts
WHERE Products.Id = OrderProducts.ProductId
GROUP BY ProductName;

-- 8
SELECT FirstName
FROM Customers, Orders, OrderProducts
WHERE Customers.Id = Orders.CustomerId
AND Orders.Id = OrderProducts.OrderId
AND ProductId NOT IN
(
    SELECT Id
    FROM Products
);

-- 9
SELECT TOP 3 FirstName, COUNT(ProductId) AS ProductsCount
FROM Customers, Orders, OrderProducts
WHERE Customers.Id = Orders.CustomerId
AND Orders.Id = OrderProducts.OrderId
GROUP BY FirstName
ORDER BY ProductsCount;

-- 10
SELECT ProductName
FROM Products
WHERE Id NOT IN
(
    SELECT ProductId
    FROM OrderProducts
);

-- 11
SELECT FirstName
FROM Customers
WHERE Id IN
(
    SELECT CustomerId
    FROM Orders, OrderProducts
    WHERE Orders.Id = OrderProducts.OrderId
    GROUP BY CustomerId
    HAVING COUNT(ProductId) =
    (
        SELECT COUNT(*)
        FROM Products
    )
);