CREATE TABLE [US].[OPRJ] (
    [PrjCode]    NVARCHAR (20)  COLLATE SQL_Latin1_General_CP850_CI_AS NOT NULL,
    [PrjName]    NVARCHAR (100) COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [Locked]     CHAR (1)       COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [DataSource] CHAR (1)       COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [UserSign]   SMALLINT       NULL,
    [ValidFrom]  DATETIME       NULL,
    [ValidTo]    DATETIME       NULL,
    [Active]     CHAR (1)       COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [LogInstanc] INT            NULL,
    [UserSign2]  SMALLINT       NULL,
    [UpdateDate] DATETIME       NULL,
    [DTVId]      NVARCHAR (8)   COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    CONSTRAINT [OPRJ_PRIMARY] PRIMARY KEY CLUSTERED ([PrjCode] ASC)
);


GO

