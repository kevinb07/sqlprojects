CREATE TABLE [GB].[OFPR] (
    [AbsEntry]   INT           NOT NULL,
    [Code]       NVARCHAR (20) COLLATE SQL_Latin1_General_CP850_CI_AS NOT NULL,
    [Name]       NVARCHAR (20) COLLATE SQL_Latin1_General_CP850_CI_AS NOT NULL,
    [F_RefDate]  DATETIME      NULL,
    [T_RefDate]  DATETIME      NULL,
    [F_DueDate]  DATETIME      NULL,
    [T_DueDate]  DATETIME      NULL,
    [F_TaxDate]  DATETIME      NULL,
    [T_TaxDate]  DATETIME      NULL,
    [Free2]      CHAR (1)      COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [Free3]      CHAR (1)      COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [DataSource] CHAR (1)      COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [UserSign]   SMALLINT      NULL,
    [SubNum]     INT           NULL,
    [Free]       CHAR (1)      COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [Free1]      CHAR (1)      COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [Addition]   CHAR (1)      COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [AddNum]     INT           NULL,
    [Category]   NVARCHAR (10) COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [Indicator]  NVARCHAR (10) COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [LogInstanc] INT           NULL,
    [UpdateDate] DATETIME      NULL,
    [WasStatChd] CHAR (1)      COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [PeriodStat] CHAR (1)      COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [UserSign2]  SMALLINT      NULL,
    CONSTRAINT [OFPR_PRIMARY] PRIMARY KEY CLUSTERED ([AbsEntry] ASC)
);


GO

