CREATE TABLE sales_data (
    Order_ID INT,
    Order_Date DATE,
    Customer_Name VARCHAR(50),
    City VARCHAR(30),
    Category VARCHAR(30),
    Product VARCHAR(50),
    Quantity INT,
    Unit_Price INT,
    Discount INT,
    Profit INT
);

INSERT INTO sales_data VALUES
(1001, '2026-01-05', 'Aarav Sharma', 'Lucknow', 'Electronics', 'Wireless Mouse', 2, 800, 50, 350),
(1002, '2026-01-08', 'Priya Verma', 'Delhi', 'Furniture', 'Office Chair', 1, 6500, 500, 1200),
(1003, '2026-01-12', 'Rohan Gupta', 'Mumbai', 'Electronics', 'USB-C Hub', 3, 1200, 100, 800),
(1004, '2026-01-18', 'Sneha Singh', 'Lucknow', 'Office Supplies', 'Notebook Set', 5, 300, 0, 450),
(1005, '2026-01-25', 'Vikram Rao', 'Bengaluru', 'Electronics', 'Mechanical Keyboard', 1, 3500, 300, 750),
(1006, '2026-02-02', 'Ananya Joshi', 'Delhi', 'Office Supplies', 'Desk Organizer', 2, 750, 50, 300),
(1007, '2026-02-07', 'Karan Mehta', 'Mumbai', 'Furniture', 'Study Table', 1, 8500, 700, 1500),
(1008, '2026-02-14', 'Neha Tiwari', 'Lucknow', 'Electronics', 'Bluetooth Speaker', 2, 2200, 200, 900),
(1009, '2026-02-19', 'Amit Yadav', 'Bengaluru', 'Office Supplies', 'Printer Paper', 4, 450, 0, 400),
(1010, '2026-02-24', 'Pooja Nair', 'Delhi', 'Electronics', 'Webcam HD', 1, 2800, 250, 650),
(1011, '2026-03-03', 'Rahul Mishra', 'Lucknow', 'Furniture', 'Bookshelf', 1, 4500, 300, 950),
(1012, '2026-03-09', 'Divya Kapoor', 'Mumbai', 'Electronics', 'Wireless Mouse', 4, 800, 100, 700),
(1013, '2026-03-15', 'Suresh Kumar', 'Delhi', 'Office Supplies', 'Pen Pack', 10, 150, 0, 500),
(1014, '2026-03-21', 'Meera Das', 'Bengaluru', 'Furniture', 'Office Chair', 2, 6500, 800, 2200),
(1015, '2026-03-28', 'Arjun Singh', 'Lucknow', 'Electronics', 'Laptop Stand', 3, 1100, 150, 750);



-- Query 1: Total Revenue aur Total Profit
SELECT 
    SUM((Quantity * Unit_Price) - Discount) AS Total_Revenue,
    SUM(Profit) AS Total_Profit
FROM sales_data;

-- Query 2: Category-wise Revenue aur Profit
SELECT 
    Category,
    SUM((Quantity * Unit_Price) - Discount) AS Category_Revenue,
    SUM(Profit) AS Category_Profit
FROM sales_data
GROUP BY Category
ORDER BY Category_Revenue DESC;

-- Query 3: City-wise Total Orders aur Sales
SELECT 
    City,
    COUNT(Order_ID) AS Total_Orders,
    SUM((Quantity * Unit_Price) - Discount) AS City_Sales
FROM sales_data
GROUP BY City
ORDER BY City_Sales DESC;

-- Query 4: Top 3 Best-Selling Products
SELECT 
    Product,
    SUM(Quantity) AS Total_Units_Sold
FROM sales_data
GROUP BY Product
ORDER BY Total_Units_Sold DESC
LIMIT 3;

-- Query 5: Lucknow ke High-Profit Orders (Profit > 500)
SELECT 
    Order_ID, Customer_Name, Product, Profit
FROM sales_data
WHERE City = 'Lucknow' AND Profit > 500
ORDER BY Profit DESC;
