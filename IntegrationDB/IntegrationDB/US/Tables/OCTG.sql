CREATE TABLE [US].[OCTG] (
    [GroupNum]   SMALLINT        NOT NULL,
    [PymntGroup] NVARCHAR (100)  COLLATE SQL_Latin1_General_CP850_CI_AS NOT NULL,
    [PayDuMonth] CHAR (1)        COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [ExtraMonth] SMALLINT        NULL,
    [ExtraDays]  SMALLINT        NULL,
    [PaymntsNum] SMALLINT        NULL,
    [CredLimit]  NUMERIC (19, 6) NULL,
    [VolumDscnt] NUMERIC (19, 6) NULL,
    [LatePyChrg] NUMERIC (19, 6) NULL,
    [ObligLimit] NUMERIC (19, 6) NULL,
    [ListNum]    SMALLINT        NULL,
    [Payments]   CHAR (1)        COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [NumOfPmnts] SMALLINT        NULL,
    [Payment1]   NUMERIC (19, 6) NULL,
    [DataSource] CHAR (1)        COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [UserSign]   SMALLINT        NULL,
    [OpenRcpt]   CHAR (1)        COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [DiscCode]   NVARCHAR (20)   COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [DunningCod] NVARCHAR (20)   COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [BslineDate] CHAR (1)        COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [InstNum]    SMALLINT        NULL,
    [TolDays]    SMALLINT        NULL,
    [VATFirst]   CHAR (1)        COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [CrdMthd]    CHAR (1)        COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [CshRelev]   CHAR (1)        COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [UserSign2]  SMALLINT        NULL,
    [UpdateDate] DATETIME        NULL,
    [LogInstanc] INT             NULL,
    [CreateDate] DATETIME        NULL,
    [PDueMonEnd] CHAR (1)        COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [Active]     CHAR (1)        COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    CONSTRAINT [OCTG_PRIMARY] PRIMARY KEY CLUSTERED ([GroupNum] ASC)
);


GO

