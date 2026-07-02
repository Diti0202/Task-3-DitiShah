-- ====================================================================
-- Dataset for Data Analytics: MySQL Complete Setup & Analysis
-- Table Name: sales_data
-- ====================================================================

-- --------------------------------------------------------------------
-- PART 1: TABLE CREATION
-- --------------------------------------------------------------------
-- Drop the table if it already exists to start fresh
DROP TABLE IF EXISTS sales_data;

-- Create the structure to hold your CSV data
CREATE TABLE sales_data (
    OrderID VARCHAR(50) PRIMARY KEY,
    Date DATE,
    CustomerID VARCHAR(50),
    Product VARCHAR(100),
    Quantity INT,
    UnitPrice DECIMAL(10, 2),
    ShippingAddress TEXT,
    PaymentMethod VARCHAR(50),
    OrderStatus VARCHAR(50),
    TrackingNumber VARCHAR(50),
    ItemsInCart INT,
    CouponCode VARCHAR(50),
    ReferralSource VARCHAR(50),
    TotalPrice DECIMAL(10, 2)
);

-- --------------------------------------------------------------------
-- PART 2: DATA IMPORT (MySQL Specific)
-- --------------------------------------------------------------------

LOAD DATA INFILE 'Dataset for Data Analytics.xlsx - Sheet1.csv'
INTO TABLE sales_data
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- --------------------------------------------------------------------
-- PART 3: DATA ANALYSIS QUERIES
-- --------------------------------------------------------------------

-- 1. Product Performance: Total Revenue and Volume
-- Evaluates which products generate the most revenue and volume, excluding cancelled/returned orders.
SELECT 
    Product, 
    COUNT(OrderID) AS TotalOrders, 
    SUM(Quantity) AS TotalItemsSold, 
    AVG(TotalPrice) AS AverageOrderValue,
    SUM(TotalPrice) AS TotalRevenue
FROM 
    sales_data
WHERE 
    OrderStatus IN ('Shipped', 'Delivered')
GROUP BY 
    Product
ORDER BY 
    TotalRevenue DESC;


-- 2. Customer Acquisition: Referral Source Impact
-- Analyzes which marketing channels drive the highest order volume and sales.
SELECT 
    ReferralSource, 
    COUNT(OrderID) AS OrdersGenerated, 
    SUM(TotalPrice) AS RevenueGenerated,
    AVG(ItemsInCart) AS AvgCartSize
FROM 
    sales_data
WHERE 
    ReferralSource IS NOT NULL 
    AND ReferralSource != ''
    AND OrderStatus != 'Cancelled'
GROUP BY 
    ReferralSource
ORDER BY 
    OrdersGenerated DESC;


-- 3. Operational Insights: Payment Method Popularity
-- Identifies preferred payment methods and their average transaction size.
SELECT 
    PaymentMethod, 
    COUNT(OrderID) AS NumberOfTransactions, 
    SUM(TotalPrice) AS TotalTransactionValue,
    AVG(TotalPrice) AS AverageTransactionValue
FROM 
    sales_data
GROUP BY 
    PaymentMethod
ORDER BY 
    NumberOfTransactions DESC;


-- 4. Promotional Impact: Coupon Code Usage
-- Evaluates the financial impact of different promotional codes.
SELECT 
    CouponCode, 
    COUNT(OrderID) AS TimesUsed, 
    SUM(TotalPrice) AS RevenueWithCoupon
FROM 
    sales_data
WHERE 
    CouponCode IS NOT NULL 
    AND CouponCode != ''
GROUP BY 
    CouponCode
ORDER BY 
    TimesUsed DESC;