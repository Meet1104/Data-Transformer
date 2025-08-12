CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(20) NOT NULL,
    LastName VARCHAR(20) NOT NULL,
    Email VARCHAR(30) NOT NULL,
    RegistrationDate DATE NOT NULL
);

INSERT INTO Customers (CustomerID, FirstName, LastName, Email, RegistrationDate) VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2022-03-15'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '2021-11-02');

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount) VALUES
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75);

CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(20) NOT NULL,
    LastName VARCHAR(20) NOT NULL,
    Department VARCHAR(20) NOT NULL,
    HireDate DATE NOT NULL,
    Salary DECIMAL(12, 2)
);

INSERT INTO Employee (EmployeeID, FirstName, LastName, Department, HireDate, Salary) VALUES
(1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000.00),
(2, 'Susan', 'Lee', 'HR', '2021-03-20', 5000.00);

--1st Querie--

SELECT o.OrderID, o.OrderDate, o.TotalAmount, c.FirstName, c.LastName
FROM Orders o
INNER JOIN Customer c ON o.CustomerID = c.CustomerID;

--2nd Querie--

SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.TotalAmount
FROM Customer c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID;

--3rd Querie--

SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.TotalAmount
FROM Customer c
RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID;

--4th Querie--

SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.TotalAmount
FROM Customer c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
UNION
SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.TotalAmount
FROM Customer c
RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID;

--5th Querie--

SELECT DISTINCT c.*
FROM Customer c
JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE o.TotalAmount > (SELECT AVG(TotalAmount) FROM Orders);

--6th Querie--

SELECT *
FROM Employee
WHERE Salary > (SELECT AVG(Salary) FROM Employee);

--7th Querie--

SELECT OrderID, YEAR(OrderDate) AS OrderYear, MONTH(OrderDate) AS OrderMonth
FROM Orders;

--8th Querie--

SELECT OrderID, DATEDIFF(CURDATE(), OrderDate) AS DaysDifference
FROM Orders;

--9th Querie--

SELECT OrderID, DATE_FORMAT(OrderDate, '%d-%b-%Y') AS FormattedDate
FROM Orders;

--10th Querie--

SELECT CONCAT(FirstName, ' ', LastName) AS FullName
FROM Customer;

--11th Querie--

SELECT REPLACE(FirstName, 'John', 'Jonathan') AS UpdatedFirstName, LastName
FROM Customer;

--12th Querie--

SELECT UPPER(FirstName) AS UpperFirstName, LOWER(LastName) AS LowerLastName
FROM Customer;

--13th Querie--

SELECT TRIM(Email) AS CleanEmail
FROM Customer;

--14th Querie--

SELECT OrderID, OrderDate, TotalAmount,
       SUM(TotalAmount) OVER (ORDER BY OrderDate) AS RunningTotal
FROM Orders;

--15th Querie--

SELECT OrderID, TotalAmount,
       RANK() OVER (ORDER BY TotalAmount DESC) AS OrderRank
FROM Orders;

--16th Querie--

SELECT OrderID, TotalAmount,
       CASE
           WHEN TotalAmount > 1000 THEN '10% Off'
           WHEN TotalAmount > 500 THEN '5% Off'
           ELSE 'No Discount'
       END AS Discount
FROM Orders;

--17th Querie--

SELECT EmployeeID, FirstName, LastName, Salary,
       CASE
           WHEN Salary >= 50000 THEN 'High'
           WHEN Salary >= 20000 THEN 'Medium'
           ELSE 'Low'
       END AS SalaryCategory
FROM Employee;

