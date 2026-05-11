CREATE DATABASE Quanlybanhang;

USE Quanlybanhang;

CREATE TABLE Customer (
    CtID INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    CtName VARCHAR(30) NOT NULL,
    CtAge INT DEFAULT 0
);

CREATE TABLE Order1 (
    OrderID INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    CtID INT,
    DateBuy DATETIME,
    TotalPrice FLOAT,

    FOREIGN KEY(CtID)
    REFERENCES Customer(CtID)
);

CREATE TABLE Product (
    ProductID INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    ProductName VARCHAR(50) NOT NULL UNIQUE,
    ProductPrice FLOAT NOT NULL
);

CREATE TABLE OderDetail(
    OrderID INT,
    ProductID INT,
    OderQTY INT NOT NULL,

    PRIMARY KEY(OrderID, ProductID),

    FOREIGN KEY(OrderID)
    REFERENCES Order1(OrderID),

    FOREIGN KEY(ProductID)
    REFERENCES Product(ProductID)
);
insert into customer(CtName , Ctage) 
value ('Minh Quan' , 10),
('Ngoc Oanh' ,20),
('Hong Ha' ,50);
insert into order1(CtID , DateBuy, TotalPrice) 
value (1, '2006-03-21', null),
(2, '2006-03-23', null),
(1, '2006-03-16', null);
insert into product (Productname , ProductPrice)
value ('May Giat',3),
('Tu Lanh',5),
('Dieu Hoa',7),
('Quat',1),
('Bep Dien',2);
insert into oderdetail(OrderID , ProductID, OderQTY)
value(1,1,3),
(1,3,7),
(1,4,2),
(2,1,1), 
(3,1,8),
(2,5,4),
(2,3,3);

select * from order1;
SELECT C.CtName, P.ProductName
FROM Customer C
JOIN Order1 O
ON C.CtID = O.CtID
JOIN OderDetail OD
ON O.OrderID = OD.OrderID
JOIN Product P
ON OD.ProductID = P.ProductID;
SELECT C.CtName
FROM Customer C
LEFT JOIN Order1 O
ON C.CtID = O.CtID
WHERE O.OrderID IS NULL;
SELECT 
    O.OrderID,
    O.DateBuy,
    SUM(OD.OderQTY * P.ProductPrice) AS TotalPrice
FROM Order1 O
JOIN OderDetail OD
ON O.OrderID = OD.OrderID
JOIN Product P
ON OD.ProductID = P.ProductID
GROUP BY O.OrderID, O.DateBuy;


