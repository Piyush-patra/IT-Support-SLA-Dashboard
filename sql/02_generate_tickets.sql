-- Project: IT Support Ticket SLA Dashboard
-- Purpose: Generate 2,000 synthetic support tickets
-- Database: ITSupportSLA
-- All data is fictional.

USE ITSupportSLA;
GO

-- Safety check: Do not insert duplicate tickets.
IF EXISTS (SELECT 1 FROM dbo.SupportTickets)
BEGIN
    PRINT 'Table already contains data. No tickets inserted.';
END
ELSE
BEGIN

    ;WITH Numbers AS
    (
        SELECT TOP (2000)
            ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS N
        FROM sys.all_objects AS a
        CROSS JOIN sys.all_objects AS b
    ),
    TicketData AS
    (
        SELECT
            N,

            CASE N % 4
                WHEN 0 THEN 'Critical'
                WHEN 1 THEN 'High'
                WHEN 2 THEN 'Medium'
                ELSE 'Low'
            END AS Priority,

            CASE N % 5
                WHEN 0 THEN 'Hardware'
                WHEN 1 THEN 'Software'
                WHEN 2 THEN 'Network'
                WHEN 3 THEN 'Access'
                ELSE 'Email'
            END AS Category,

            CASE (N / 5) % 4
                WHEN 0 THEN 'Service Desk'
                WHEN 1 THEN 'Infrastructure'
                WHEN 2 THEN 'Application Support'
                ELSE 'Security'
            END AS AssignedTeam,

            DATEADD(
                MINUTE,
                (N * 37) % 1440,
                DATEADD(
                    DAY,
                    (N * 73) % 180,
                    CAST('2026-01-01' AS DATETIME2)
                )
            ) AS CreatedDate,

            CASE N % 4
                WHEN 0 THEN 4
                WHEN 1 THEN 8
                WHEN 2 THEN 24
                ELSE 48
            END AS SLAHours,

            CASE
                WHEN N % 10 = 0 THEN 'Open'
                ELSE 'Resolved'
            END AS Status

        FROM Numbers
    )

    INSERT INTO dbo.SupportTickets
    (
        Priority,
        Category,
        AssignedTeam,
        CreatedDate,
        ResolvedDate,
        SLAHours,
        Status
    )

    SELECT
        Priority,
        Category,
        AssignedTeam,
        CreatedDate,

        CASE
            WHEN Status = 'Open' THEN NULL
            ELSE DATEADD(
                MINUTE,
                30 + (N * 97) % (SLAHours * 90),
                CreatedDate
            )
        END AS ResolvedDate,

        SLAHours,
        Status

    FROM TicketData;

    PRINT 'Synthetic ticket generation completed.';

END;
GO