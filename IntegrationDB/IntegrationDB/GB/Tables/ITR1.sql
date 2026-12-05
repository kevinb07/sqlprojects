CREATE TABLE [GB].[ITR1] (
    [ReconNum]   INT             NOT NULL,
    [LineSeq]    INT             NOT NULL,
    [ShortName]  NVARCHAR (15)   COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [TransId]    INT             NULL,
    [TransRowId] INT             NULL,
    [SrcObjTyp]  NVARCHAR (20)   COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [SrcObjAbs]  INT             NULL,
    [ReconSum]   NUMERIC (19, 6) NULL,
    [ReconSumFC] NUMERIC (19, 6) NULL,
    [ReconSumSC] NUMERIC (19, 6) NULL,
    [FrgnCurr]   NVARCHAR (3)    COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [SumMthCurr] NUMERIC (19, 6) NULL,
    [IsCredit]   CHAR (1)        COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [Account]    NVARCHAR (15)   COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [CashDisSum] NUMERIC (19, 6) NULL,
    [WTSum]      NUMERIC (19, 6) NULL,
    [WTSumFC]    NUMERIC (19, 6) NULL,
    [WTSumSC]    NUMERIC (19, 6) NULL,
    [ExpSum]     NUMERIC (19, 6) NULL,
    [ExpSumFC]   NUMERIC (19, 6) NULL,
    [ExpSumSC]   NUMERIC (19, 6) NULL,
    [netBefDisc] NUMERIC (19, 6) NULL,
    [MIEntry]    INT             NULL,
    [MIType]     NVARCHAR (20)   COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [InstID]     INT             NULL,
    [IntrsStat]  CHAR (1)        COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    CONSTRAINT [ITR1_PRIMARY] PRIMARY KEY CLUSTERED ([ReconNum] ASC, [LineSeq] ASC)
);


GO

