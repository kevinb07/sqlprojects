CREATE TABLE [GB].[ORTT] (
    [RateDate]   DATETIME        NOT NULL,
    [Currency]   NVARCHAR (3)    COLLATE SQL_Latin1_General_CP850_CI_AS NOT NULL,
    [Rate]       NUMERIC (19, 6) NULL,
    [DataSource] CHAR (1)        COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [UserSign]   SMALLINT        NULL,
    [LogInstanc] INT             NULL,
    [UpdateDate] DATETIME        NULL,
    [UserSign2]  INT             NULL,
    CONSTRAINT [ORTT_PRIMARY] PRIMARY KEY CLUSTERED ([RateDate] ASC, [Currency] ASC)
);


GO

