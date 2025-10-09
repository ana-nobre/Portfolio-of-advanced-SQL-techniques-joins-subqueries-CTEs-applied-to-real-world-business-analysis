use northwind;

-- Used them to explore the data, understand relationships, and confirm column names before creating joins or filters.
SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM OrderDetails;


SELECT 												-- Select each customer and the total amount they spent on all orders
    c.CustomerID,                                   -- Select the unique ID of each customer
    SUM(od.UnitPrice * od.Quantity) AS TotalSpent   -- Calculate total money spent (price * quantity) for each customer
FROM Customers AS c									-- Define the main table (Customers) and give it an alias "c"
JOIN Orders AS o 									-- Join the Orders table (alias "o") to link each customer with their orders
    ON c.CustomerID = o.CustomerID                  -- Match customers with their orders by CustomerID
JOIN OrderDetails AS od 							-- Join the OrderDetails table (alias "od") to get product details of each order
    ON o.OrderID = od.OrderID                       -- Match orders with their detailed items by OrderID
GROUP BY c.CustomerID;								-- Group the results by customer so we can calculate totals per customer










