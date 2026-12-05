CREATE TABLE [GB].[OITR] (
    [ReconNum]   INT             NOT NULL,
    [IsCard]     CHAR (1)        COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [ReconType]  NVARCHAR (2)    COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [ReconDate]  DATETIME        NULL,
    [Total]      NUMERIC (19, 6) NULL,
    [ReconCurr]  NVARCHAR (3)    COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [Canceled]   CHAR (1)        COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [CancelAbs]  INT             NULL,
    [IsSystem]   CHAR (1)        COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [InitObjTyp] NVARCHAR (20)   COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [InitObjAbs] INT             NULL,
    [CreateDate] DATETIME        NULL,
    [CreateTime] SMALLINT        NULL,
    [DataSource] CHAR (1)        COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [UserSign]   SMALLINT        NULL,
    [ReconRule1] NVARCHAR (2)    COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [ReconRule2] NVARCHAR (2)    COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [ReconRule3] NVARCHAR (2)    COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [IsMultiBP]  CHAR (1)        COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [VersionNum] NVARCHAR (13)   COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [OldMatNum]  INT             NULL,
    [ReconJEId]  INT             NULL,
    [BuildDesc]  NVARCHAR (50)   COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [BPLId]      INT             NULL,
    [BPLName]    NVARCHAR (200)  COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [VATRegNum]  NVARCHAR (32)   COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [IsElectr]   CHAR (1)        COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [CreateTS]   INT             NULL,
    [UpdateTS]   INT             NULL,
    [ObjType]    NVARCHAR (20)   COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    CONSTRAINT [OITR_PRIMARY] PRIMARY KEY CLUSTERED ([ReconNum] ASC)
);


GO

