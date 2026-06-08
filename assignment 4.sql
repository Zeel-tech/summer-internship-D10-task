CREATE PROCEDURE GetAverageFreight
AS
BEGIN
    SELECT AVG(Freight) AS AverageFreight
    FROM Orders;
END;



CREATE PROCEDURE EmployeesByCountry
AS
BEGIN
    SELECT Country,
           COUNT(*) AS TotalEmployees
    FROM Employees
    GROUP BY Country;
END;



CREATE PROCEDURE SalesByQuarter
AS
BEGIN
    SELECT DATEPART(QUARTER, OrderDate) AS Quarter,
           SUM(Freight) AS TotalSales
    FROM Orders
    GROUP BY DATEPART(QUARTER, OrderDate);
END;




CREATE PROCEDURE SalesByCategory
AS
BEGIN
    SELECT CategoryID,
           COUNT(*) AS TotalProducts
    FROM Products
    GROUP BY CategoryID;
END;



CREATE PROCEDURE MostExpensiveProducts
AS
BEGIN
    SELECT *
    FROM Products
    WHERE UnitPrice =
    (
        SELECT MAX(UnitPrice)
        FROM Products
    );
END;


CREATE PROCEDURE InsertCustomer
    @CustomerID VARCHAR(10),
    @CompanyName VARCHAR(50)
AS
BEGIN
    INSERT INTO Customers(CustomerID, CompanyName)
    VALUES(@CustomerID, @CompanyName);
END;



CREATE PROCEDURE UpdateCustomer
    @CustomerID VARCHAR(10),
    @CompanyName VARCHAR(50)
AS
BEGIN
    UPDATE Customers
    SET CompanyName = @CompanyName
    WHERE CustomerID = @CustomerID;
END;