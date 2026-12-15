-- =============================================
-- Lab 07 - Book Management System (BMS) Database Script
-- =============================================

USE [master];
GO

-- Create database if it does not exist
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'Lab07BMS')
BEGIN
    CREATE DATABASE [Lab07BMS];
END
GO

USE [Lab07BMS];
GO

-- Create books table
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = N'books' AND type = 'U')
BEGIN
    CREATE TABLE [dbo].[books] (
        [Id]          INT           IDENTITY (1, 1) NOT NULL PRIMARY KEY,
        [title]       NVARCHAR (50) NULL,
        [author]      NVARCHAR (50) NULL,
        [description] NVARCHAR (50) NULL,
        [publisher]   NVARCHAR (50) NULL,
        [status]      NVARCHAR (50) NULL,
        [category]    NVARCHAR (50) NULL
    );
END
GO

-- Sample Data (Optional)
INSERT INTO [dbo].[books] ([title], [author], [description], [publisher], [status], [category])
VALUES 
    (N'Software Modeling Basics', N'Arif Nawaz', N'Introduction to software modeling concepts', N'Tech Press', N'Available', N'Software Engineering'),
    (N'UML Essentials', N'Arif Nawaz', N'Practical guide to UML diagrams', N'Academic House', N'Available', N'Modeling'),
    (N'Design Patterns in Practice', N'Arif Nawaz', N'Applying reusable design patterns', N'CodeWorld', N'Issued', N'Programming');
GO
