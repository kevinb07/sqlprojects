CREATE TABLE [GB].[OPRC] (
    [PrcCode]    NVARCHAR (8)    COLLATE SQL_Latin1_General_CP850_CI_AS NOT NULL,
    [PrcName]    NVARCHAR (30)   COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [GrpCode]    NVARCHAR (4)    COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [Balance]    NUMERIC (19, 6) NULL,
    [Locked]     CHAR (1)        COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [DataSource] CHAR (1)        COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [UserSign]   SMALLINT        NULL,
    [DimCode]    SMALLINT        NULL,
    [CCTypeCode] NVARCHAR (8)    COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [ValidFrom]  DATETIME        NULL,
    [ValidTo]    DATETIME        NULL,
    [Active]     CHAR (1)        COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [LogInstanc] INT             NULL,
    [UserSign2]  SMALLINT        NULL,
    [UpdateDate] DATETIME        NULL,
    [CCOwner]    INT             NULL,
    CONSTRAINT [OPRC_PRIMARY] PRIMARY KEY CLUSTERED ([PrcCode] ASC)
);


GO

