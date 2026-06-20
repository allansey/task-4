-- Create Customers table
CREATE TABLE IF NOT EXISTS Customers (
    CustomerID TEXT PRIMARY KEY,
    CustomerName TEXT,
    Region TEXT,
    SignupDate DATE
);

-- Note: We assume Customers data is imported from Customers.csv

-- Create a mock Orders table to demonstrate joins and aggregations
CREATE TABLE IF NOT EXISTS Orders (
    OrderID INTEGER PRIMARY KEY AUTOINCREMENT,
    CustomerID TEXT,
    OrderDate DATE,
    OrderAmount DECIMAL(10, 2),
    FOREIGN KEY(CustomerID) REFERENCES Customers(CustomerID)
);

-- Insert some mock data into Orders
INSERT INTO Orders (CustomerID, OrderDate, OrderAmount) VALUES
('C0001', '2024-01-15', 150.50),
('C0001', '2024-02-20', 200.00),
('C0002', '2024-03-05', 99.99),
('C0003', '2024-03-10', 50.00),
('C0005', '2024-04-01', 300.25),
('C0010', '2024-04-15', 120.00),
('C0015', '2024-05-20', 450.00),
('C0020', '2024-06-11', 75.50);

-- a. Use SELECT, WHERE, ORDER BY, GROUP BY
-- Find the number of customers in each region who signed up after 2023-01-01
SELECT Region, COUNT(CustomerID) as TotalCustomers
FROM Customers
WHERE SignupDate > '2023-01-01'
GROUP BY Region
ORDER BY TotalCustomers DESC;

-- b. Use JOINS (INNER, LEFT, RIGHT)
-- INNER JOIN: Get customers and their order amounts
SELECT c.CustomerName, c.Region, o.OrderDate, o.OrderAmount
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID;

-- LEFT JOIN: Get all customers and their orders (if any)
SELECT c.CustomerName, o.OrderID, o.OrderAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
LIMIT 10; -- Limiting to 10 for readability

-- c. Write subqueries
-- Find customers who have made an order with an amount greater than the average order amount
SELECT CustomerName, Region
FROM Customers
WHERE CustomerID IN (
    SELECT CustomerID
    FROM Orders
    WHERE OrderAmount > (SELECT AVG(OrderAmount) FROM Orders)
);

-- d. Use aggregate functions (SUM, AVG)
-- Calculate total and average order amount per customer
SELECT c.CustomerName, SUM(o.OrderAmount) as TotalSpent, AVG(o.OrderAmount) as AverageSpent
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerName;

-- e. Create views for analysis
-- Create a view of high-value customers (spent more than 200 in total)
CREATE VIEW IF NOT EXISTS HighValueCustomers AS
SELECT c.CustomerID, c.CustomerName, c.Region, SUM(o.OrderAmount) as TotalSpent
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.CustomerName, c.Region
HAVING SUM(o.OrderAmount) > 200;

-- Select from the view
SELECT * FROM HighValueCustomers;

-- f. Optimize queries with indexes
-- Create an index on the Region column in Customers to speed up region-based filtering
CREATE INDEX IF NOT EXISTS idx_customers_region ON Customers(Region);

-- Create an index on CustomerID in Orders to speed up joins
CREATE INDEX IF NOT EXISTS idx_orders_customerid ON Orders(CustomerID);
