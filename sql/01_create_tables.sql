-- Project: IT Support Ticket SLA Dashboard
-- Database: ITSupportSLA
-- Dataset: Synthetic IT support tickets

-- Create the project database if it does not exist
IF DB_ID('ITSupportSLA') IS NULL
BEGIN
    CREATE DATABASE ITSupportSLA;
END;
GO

USE ITSupportSLA;
GO

-- Create the support tickets table
-- Run this only when the table does not already exist.

IF OBJECT_ID('dbo.SupportTickets', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.SupportTickets
    (
        TicketID INT IDENTITY(1,1) PRIMARY KEY,
        Priority VARCHAR(20) NOT NULL,
        Category VARCHAR(50) NOT NULL,
        AssignedTeam VARCHAR(50) NOT NULL,
        CreatedDate DATETIME2 NOT NULL,
        ResolvedDate DATETIME2 NULL,
        SLAHours INT NOT NULL,
        Status VARCHAR(20) NOT NULL
    );
END;
GO