CREATE TABLE [GB].[CDC1] (
    [CdcCode]   NVARCHAR (20)   COLLATE SQL_Latin1_General_CP850_CI_AS NOT NULL,
    [LineId]    INT             NOT NULL,
    [NumOfDays] SMALLINT        NULL,
    [Discount]  NUMERIC (19, 6) NULL,
    [Day]       SMALLINT        NULL,
    [Month]     SMALLINT        NULL,
    CONSTRAINT [CDC1_PRIMARY] PRIMARY KEY CLUSTERED ([CdcCode] ASC, [LineId] ASC)
);


GO

