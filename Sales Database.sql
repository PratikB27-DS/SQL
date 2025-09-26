create database sales ;

select * from sales.customers ;

select * from sales.employees ;

select * from sales.orders ;

select * from sales.orders_master ;

select * from sales.productcategories ;

select * from sales.products ;

select * from sales.productsubcategories ;

select * from sales.vendorproduct ;

select * from sales.vendors ;

-- Q.4
SELECT 
    p.ProductID,
    p.ProductName,
    SUM(o.OrderQty) AS TotalOrderCount
FROM orders o
JOIN products p ON o.ProductID = p.ProductID
GROUP BY p.ProductID, p.ProductName 
ORDER BY TotalOrderCount DESC 
LIMIT 1;

-- Q.6
SELECT v.VendorID, v.VendorName, COUNT(DISTINCT p.SubCategoryID) AS SubcategoryCount
FROM vendors v
JOIN vendorproduct vp ON v.VendorID = vp.VendorID
JOIN products p ON vp.ProductID = p.ProductID
GROUP BY v.VendorID, v.VendorName
HAVING COUNT(DISTINCT p.SubCategoryID) > 1;

-- Q.7
SELECT e.EmployeeID, e.FullName, AVG(o.SubTotal) AS AvgSubTotal
FROM employees e
JOIN orders o ON e.EmployeeID = o.EmployeeID
GROUP BY e.EmployeeID, e.FullName
HAVING AVG(o.SubTotal) > 5000;

-- Q.8
SELECT o.CustomerID, CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName, COUNT(*) AS OrderCount, SUM(o.TotalDue) AS TotalAmount
FROM orders o
JOIN customers c ON o.CustomerID = c.CustomerID
GROUP BY o.CustomerID, CustomerName
HAVING OrderCount = 1 AND TotalAmount > 20000;

-- Q.9
SELECT p.ProductID, p.ProductName
FROM products p
LEFT JOIN orders o ON p.ProductID = o.ProductID
WHERE o.ProductID IS NULL;

-- Q.10
SELECT psc.SubCategoryID, psc.SubCategoryName, SUM(o.OrderQty * o.UnitPrice * (1 - o.UnitPriceDiscount)) AS TotalRevenue
FROM orders o
JOIN products p ON o.ProductID = p.ProductID
JOIN productsubcategories psc ON p.SubCategoryID = psc.SubCategoryID
GROUP BY psc.SubCategoryID, psc.SubCategoryName
ORDER BY TotalRevenue DESC
LIMIT 1;

-- Q.12
SELECT DISTINCT v.VendorID, v.VendorName
FROM vendors v
JOIN vendorproduct vp ON v.VendorID = vp.VendorID
JOIN products p ON vp.ProductID = p.ProductID
JOIN productsubcategories psc ON p.SubCategoryID = psc.SubCategoryID
JOIN productcategories pc ON psc.CategoryID = pc.CategoryID
WHERE pc.CategoryName = 'Bikes'
  AND v.VendorID NOT IN (
      SELECT DISTINCT v2.VendorID
      FROM vendors v2
      JOIN vendorproduct vp2 ON v2.VendorID = vp2.VendorID
      JOIN products p2 ON vp2.ProductID = p2.ProductID
      JOIN productsubcategories psc2 ON p2.SubCategoryID = psc2.SubCategoryID
      JOIN productcategories pc2 ON psc2.CategoryID = pc2.CategoryID
      WHERE pc2.CategoryName = 'Clothing'
  );
  
  -- Q.13
  SELECT o.EmployeeID, COUNT(DISTINCT o.CustomerID) AS UniqueCustomerCount
FROM orders o
GROUP BY o.EmployeeID
HAVING COUNT(DISTINCT o.CustomerID) > 10;

-- Q.14
SELECT p.ProductID, p.ProductName, p.ListPrice, p.StandardCost, (p.ListPrice - p.StandardCost) AS ProfitMargin
FROM products p
ORDER BY ProfitMargin DESC
LIMIT 1;

-- Q.15
SELECT DISTINCT c.CustomerID, CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName
FROM customers c
JOIN orders o ON c.CustomerID = o.CustomerID
WHERE o.EmployeeID IS NULL;

-- Q.16
CREATE TABLE SalesFact (
    SeqNo INT AUTO_INCREMENT PRIMARY KEY,
    OrderId INT,
    OrderDate DATE,
    OrderQty INT,
    UnitPrice DECIMAL(10,2),
    UnitPriceDiscount DECIMAL(10,2),
    ShipDate DATE,
    DueDate DATE,
    CustomerId INT,
    CustomerName VARCHAR(255),
    ProductId INT,
    ProductName VARCHAR(255),
    ModelName VARCHAR(255),
    MakeFlag BOOLEAN,
    StandardCost DECIMAL(10,2),
    ListPrice DECIMAL(10,2),
    CategoryName VARCHAR(255),
    SubCategoryName VARCHAR(255),
    VendorId INT,
    VendorName VARCHAR(255),
    VendorAccountNumber VARCHAR(255),
    VendorCreditRating INT,
    VendorActiveFlag BOOLEAN,
    DayType VARCHAR(20),
    Day VARCHAR(20),
    DayShort VARCHAR(10),
    Quarter VARCHAR(10),
    QuarterYear VARCHAR(10),
    Month INT,
    MonthName VARCHAR(20),
    MonthYear VARCHAR(10),
    Week INT,
    WeekName VARCHAR(10),
    Year INT
);

INSERT INTO salesfact (
    OrderId, OrderDate, OrderQty, UnitPrice, UnitPriceDiscount, ShipDate, DueDate, CustomerId,
    CustomerName, ProductId, ProductName, ModelName, MakeFlag, StandardCost, ListPrice,
    CategoryName, SubCategoryName, VendorId, VendorName
)
SELECT
    o.SalesOrderID,
    STR_TO_DATE(o.OrderDate, '%m/%d/%Y'),
    o.OrderQty,
    o.UnitPrice,
    o.UnitPriceDiscount,
    STR_TO_DATE(o.ShipDate, '%m/%d/%Y'),
    STR_TO_DATE(o.DueDate, '%m/%d/%Y'),
    c.CustomerID,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    p.ProductID,
    p.ProductName,
    p.ModelName,
    p.MakeFlag,
    p.StandardCost,
    p.ListPrice,
    pc.CategoryName,
    psc.SubCategoryName,
    v.VendorID,
    v.VendorName
FROM orders o
JOIN customers c ON o.CustomerID = c.CustomerID
JOIN products p ON o.ProductID = p.ProductID
JOIN productsubcategories psc ON p.SubCategoryID = psc.SubCategoryID
JOIN productcategories pc ON psc.CategoryID = pc.CategoryID
JOIN vendorproduct vp ON p.ProductID = vp.ProductID
JOIN vendors v ON vp.VendorID = v.VendorID;

select * from salesfact ;

