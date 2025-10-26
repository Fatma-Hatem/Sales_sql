create database Sales2026;
use Sales2026;
 
 
CREATE TABLE Cuustomers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Country VARCHAR(50)
);
 
CREATE TABLE Oorders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Cuustomers(CustomerID)
);
 
INSERT INTO Cuustomers (CustomerID, CustomerName, Country)
VALUES (1, 'John Doe', 'USA'),
       (2, 'Jane Smith', 'UK'),
       (3, 'Carlos Sanchez', 'Mexico');
 
INSERT INTO Oorders (OrderID, CustomerID, OrderDate)
VALUES (101, 1, '2024-10-01'),
       (102, 1, '2024-10-02'),
       (103, 2, '2024-10-03');
select Cuustomers.CustomerName,Oorders.OrderID
from Cuustomers
inner join Oorders ON Cuustomers.CustomerID=Oorders.CustomerID;
