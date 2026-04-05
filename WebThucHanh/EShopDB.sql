USE master;
GO

IF EXISTS (SELECT * FROM sys.databases WHERE name = 'EShop')
BEGIN
    ALTER DATABASE EShop SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE EShop;
END
GO

CREATE DATABASE EShop;
GO

USE EShop;
GO

-- 1. Categories
CREATE TABLE Categories (
    Id nvarchar(50) PRIMARY KEY,
    Name nvarchar(50) NOT NULL,
    NameVN nvarchar(50) NOT NULL
);

-- 2. Customers
CREATE TABLE Customers (
    Id nvarchar(50) PRIMARY KEY,
    Password nvarchar(50) NOT NULL,
    Fullname nvarchar(50) NOT NULL,
    Email nvarchar(50) NOT NULL,
    Photo nvarchar(100),
    Activated bit NOT NULL DEFAULT 1
);

-- 3. Products
CREATE TABLE Products (
    Id int IDENTITY(1,1) PRIMARY KEY,
    Name nvarchar(200) NOT NULL,
    UnitPrice float NOT NULL DEFAULT 0,
    OldPrice float,
    DiscountPercentage int,
    Image nvarchar(100),
    ProductDate datetime NOT NULL DEFAULT GETDATE(),
    Available bit NOT NULL DEFAULT 1,
    CategoryId nvarchar(50) NOT NULL,
    Description nvarchar(MAX),
    FOREIGN KEY (CategoryId) REFERENCES Categories(Id) ON DELETE CASCADE
);

-- 4. Orders
CREATE TABLE Orders (
    Id int IDENTITY(1,1) PRIMARY KEY,
    CustomerId nvarchar(50) NOT NULL,
    OrderDate datetime NOT NULL DEFAULT GETDATE(),
    Address nvarchar(100) NOT NULL,
    Amount float NOT NULL DEFAULT 0,
    Description nvarchar(MAX),
    FOREIGN KEY (CustomerId) REFERENCES Customers(Id) ON DELETE CASCADE
);

-- 5. OrderDetails
CREATE TABLE OrderDetails (
    Id int IDENTITY(1,1) PRIMARY KEY,
    OrderId int NOT NULL,
    ProductId int NOT NULL,
    UnitPrice float NOT NULL DEFAULT 0,
    Quantity int NOT NULL DEFAULT 1,
    FOREIGN KEY (OrderId) REFERENCES Orders(Id) ON DELETE CASCADE,
    FOREIGN KEY (ProductId) REFERENCES Products(Id) ON DELETE CASCADE
);

-- Sample Data
INSERT INTO Categories (Id, Name, NameVN) VALUES 
('L01', 'Laptops', 'Máy tính xách tay'),
('P01', 'Phones', 'Điện thoại di động'),
('T01', 'Tablets', 'Máy tính bảng');

INSERT INTO Products (Name, UnitPrice, OldPrice, DiscountPercentage, Image, CategoryId, Description) VALUES
('iPhone 15 Pro', 999.99, 1100.00, 10, 'images/iphone15.jpg', 'P01', 'Flagship phone from Apple'),
('Samsung Galaxy S24', 899.99, 950.00, 5, 'images/s24.jpg', 'P01', 'Flagship phone from Samsung'),
('MacBook Pro M3', 1999.99, 2199.99, 10, 'images/macbook.jpg', 'L01', 'Pro laptop for creators');
GO
