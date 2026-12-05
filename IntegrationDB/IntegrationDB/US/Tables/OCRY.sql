CREATE TABLE [US].[OCRY] (
    [Code]       NVARCHAR (3)   COLLATE SQL_Latin1_General_CP850_CI_AS NOT NULL,
    [Name]       NVARCHAR (100) COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [AddrFormat] SMALLINT       NULL,
    [UserSign]   SMALLINT       NULL,
    [IsEC]       CHAR (1)       COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [ReportCode] NVARCHAR (3)   COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [TaxIdDigts] SMALLINT       NULL,
    [BnkCodDgts] INT            NULL,
    [BnkBchDgts] INT            NULL,
    [BnkActDgts] INT            NULL,
    [BnkCtKDgts] INT            NULL,
    [ValDomAcct] NVARCHAR (3)   COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [ValIban]    CHAR (1)       COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [IsBlackLst] CHAR (1)       COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [UICCode]    NVARCHAR (3)   COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [CntCodNum]  NVARCHAR (4)   COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [Siscomex]   NVARCHAR (3)   COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [IsIntraS]   CHAR (1)       COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [EAEU]       CHAR (1)       COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [ISO2Code]   NVARCHAR (2)   COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [ISO3Code]   NVARCHAR (3)   COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [ISONumeric] NVARCHAR (3)   COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    CONSTRAINT [OCRY_PRIMARY] PRIMARY KEY CLUSTERED ([Code] ASC)
);


GO

