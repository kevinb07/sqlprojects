CREATE TABLE [US].[OTAX] (
    [AbsEntry]   INT           NOT NULL,
    [SrcObjType] NVARCHAR (20) COLLATE SQL_Latin1_General_CP850_CI_AS NOT NULL,
    [SrcObjAbs]  INT           NOT NULL,
    [OrdinLNum]  INT           NOT NULL,
    [Cancelled]  CHAR (1)      COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    CONSTRAINT [OTAX_PRIMARY] PRIMARY KEY CLUSTERED ([AbsEntry] ASC)
);


GO

