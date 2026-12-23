-- IT Support Ticket SLA Dashboard
-- SQL Analysis
-- Dataset: 2,000 synthetic support tickets

USE ITSupportSLA;
GO

-- QUERY 1: Ticket count by priority
SELECT
    Priority,
    COUNT(*) AS TotalTickets
FROM dbo.SupportTickets
GROUP BY Priority
ORDER BY TotalTickets DESC;


-- QUERY 2: Ticket count by status
SELECT
    Status,
    COUNT(*) AS TotalTickets
FROM dbo.SupportTickets
GROUP BY Status
ORDER BY TotalTickets DESC;


-- QUERY 3: Average resolution time by priority
SELECT
    Priority,
    ROUND(
        AVG(DATEDIFF(MINUTE, CreatedDate, ResolvedDate) / 60.0),
        2
    ) AS AvgResolutionHours
FROM dbo.SupportTickets
WHERE Status = 'Resolved'
GROUP BY Priority;


-- QUERY 4: Identify SLA breaches
SELECT
    TicketID,
    Priority,
    SLAHours,
    ROUND(
        DATEDIFF(MINUTE, CreatedDate, ResolvedDate) / 60.0,
        2
    ) AS ResolutionHours,
    CASE
        WHEN DATEDIFF(MINUTE, CreatedDate, ResolvedDate)
             > SLAHours * 60
        THEN 'Breached'
        ELSE 'Met'
    END AS SLAStatus
FROM dbo.SupportTickets
WHERE Status = 'Resolved'
ORDER BY TicketID;


-- QUERY 5: Overall SLA compliance
SELECT
    COUNT(*) AS TotalResolvedTickets,
    SUM(
        CASE
            WHEN DATEDIFF(MINUTE, CreatedDate, ResolvedDate)
                 <= SLAHours * 60
            THEN 1 ELSE 0
        END
    ) AS SLAMetTickets,
    SUM(
        CASE
            WHEN DATEDIFF(MINUTE, CreatedDate, ResolvedDate)
                 > SLAHours * 60
            THEN 1 ELSE 0
        END
    ) AS SLABreachedTickets,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN DATEDIFF(MINUTE, CreatedDate, ResolvedDate)
                     <= SLAHours * 60
                THEN 1 ELSE 0
            END
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS SLACompliancePercentage
FROM dbo.SupportTickets
WHERE Status = 'Resolved';


-- QUERY 6: SLA breach rate by team
SELECT
    AssignedTeam,
    COUNT(*) AS TotalResolvedTickets,
    SUM(
        CASE
            WHEN DATEDIFF(MINUTE, CreatedDate, ResolvedDate)
                 > SLAHours * 60
            THEN 1 ELSE 0
        END
    ) AS BreachedTickets,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN DATEDIFF(MINUTE, CreatedDate, ResolvedDate)
                     > SLAHours * 60
                THEN 1 ELSE 0
            END
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS BreachPercentage
FROM dbo.SupportTickets
WHERE Status = 'Resolved'
GROUP BY AssignedTeam
ORDER BY BreachPercentage DESC;


-- QUERY 7: Monthly ticket volume using a CTE
WITH MonthlyTickets AS
(
    SELECT
        YEAR(CreatedDate) AS TicketYear,
        MONTH(CreatedDate) AS TicketMonth,
        COUNT(*) AS TotalTickets
    FROM dbo.SupportTickets
    GROUP BY
        YEAR(CreatedDate),
        MONTH(CreatedDate)
)
SELECT
    TicketYear,
    TicketMonth,
    TotalTickets
FROM MonthlyTickets
ORDER BY TicketYear, TicketMonth;


-- QUERY 8: Rank teams by SLA breaches
WITH TeamBreaches AS
(
    SELECT
        AssignedTeam,
        SUM(
            CASE
                WHEN DATEDIFF(MINUTE, CreatedDate, ResolvedDate)
                     > SLAHours * 60
                THEN 1 ELSE 0
            END
        ) AS BreachedTickets
    FROM dbo.SupportTickets
    WHERE Status = 'Resolved'
    GROUP BY AssignedTeam
)
SELECT
    AssignedTeam,
    BreachedTickets,
    DENSE_RANK() OVER (
        ORDER BY BreachedTickets DESC
    ) AS BreachRank
FROM TeamBreaches
ORDER BY BreachRank;
