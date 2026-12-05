CREATE TABLE [US].[OSLP] (
    [SlpCode]    INT             NOT NULL,
    [SlpName]    NVARCHAR (155)  COLLATE SQL_Latin1_General_CP850_CI_AS NOT NULL,
    [Memo]       NVARCHAR (50)   COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [Commission] NUMERIC (19, 6) NULL,
    [GroupCode]  SMALLINT        NULL,
    [Locked]     CHAR (1)        COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [DataSource] CHAR (1)        COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [UserSign]   SMALLINT        NULL,
    [EmpID]      INT             NULL,
    [Active]     CHAR (1)        COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [Telephone]  NVARCHAR (50)   COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [Mobil]      NVARCHAR (50)   COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [Fax]        NVARCHAR (50)   COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [Email]      NVARCHAR (100)  COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [DPPStatus]  CHAR (1)        COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [EncryptIV]  NVARCHAR (100)  COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    CONSTRAINT [OSLP_PRIMARY] PRIMARY KEY CLUSTERED ([SlpCode] ASC)
);


GO

