CREATE TABLE [GB].[OCDC] (
    [Code]      NVARCHAR (20)  COLLATE SQL_Latin1_General_CP850_CI_AS NOT NULL,
    [TableDesc] NVARCHAR (100) COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [ByDate]    CHAR (1)       COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [Freight]   CHAR (1)       COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [Tax]       CHAR (1)       COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [VatCrctn]  CHAR (1)       COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [BaseDate]  CHAR (1)       COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    CONSTRAINT [OCDC_PRIMARY] PRIMARY KEY CLUSTERED ([Code] ASC)
);


GO

