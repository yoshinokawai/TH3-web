-- Create the database if it doesn't exist
IF NOT EXISTS (SELECT name FROM master.dbo.sysdatabases WHERE name = N'ShopDB')
BEGIN
    CREATE DATABASE ShopDB;
END
GO

USE ShopDB;
GO

-- Create the SanPham (Product) table
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[SanPham]') AND type in (N'U'))
BEGIN
    CREATE TABLE SanPham (
        ProductID INT IDENTITY(1,1) PRIMARY KEY,
        ProductName NVARCHAR(200) NOT NULL,
        Price DECIMAL(18,2) NOT NULL,
        OldPrice DECIMAL(18,2) NULL,
        DiscountPercentage INT NULL,
        Image NVARCHAR(MAX) NULL,
        Description NVARCHAR(MAX) NULL,
        Availability BIT NOT NULL DEFAULT 1 -- 1 for In Stock, 0 for Out of Stock
    );
END
GO
