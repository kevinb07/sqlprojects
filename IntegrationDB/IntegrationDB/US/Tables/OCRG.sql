CREATE TABLE [US].[OCRG] (
    [GroupCode]  SMALLINT       NOT NULL,
    [GroupName]  NVARCHAR (100) COLLATE SQL_Latin1_General_CP850_CI_AS NOT NULL,
    [GroupType]  CHAR (1)       COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [Locked]     CHAR (1)       COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [DataSource] CHAR (1)       COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [UserSign]   SMALLINT       NULL,
    [PriceList]  SMALLINT       NULL,
    [DiscRel]    CHAR (1)       COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [EffecPrice] CHAR (1)       COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    CONSTRAINT [OCRG_PRIMARY] PRIMARY KEY CLUSTERED ([GroupCode] ASC)
);


GO

