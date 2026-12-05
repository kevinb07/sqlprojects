CREATE TABLE [US].[ODSC] (
    [BankCode]   NVARCHAR (30)  COLLATE SQL_Latin1_General_CP850_CI_AS NOT NULL,
    [BankName]   NVARCHAR (250) COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [DfltAcct]   NVARCHAR (50)  COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [DfltBranch] NVARCHAR (50)  COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [NextChckNo] INT            NULL,
    [Locked]     CHAR (1)       COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [DataSource] CHAR (1)       COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [UserSign]   SMALLINT       NULL,
    [SwiftNum]   NVARCHAR (50)  COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [IBAN]       NVARCHAR (50)  COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [CountryCod] NVARCHAR (3)   COLLATE SQL_Latin1_General_CP850_CI_AS NOT NULL,
    [PostOffice] CHAR (1)       COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [AliasName]  NVARCHAR (50)  COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [AbsEntry]   INT            NOT NULL,
    [DfltActKey] INT            NULL,
    [NextNum]    INT            NULL,
    [BsPstDate]  CHAR (1)       COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [BsValDate]  CHAR (1)       COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [BnkOpCode]  INT            NULL,
    [BsDocDate]  CHAR (1)       COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [TaxIdNum]   NVARCHAR (32)  COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [EncryptIV]  NVARCHAR (100) COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [EnDfltAcct] NTEXT          COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    [DigPayment] CHAR (1)       COLLATE SQL_Latin1_General_CP850_CI_AS NULL,
    CONSTRAINT [ODSC_PRIMARY] PRIMARY KEY CLUSTERED ([AbsEntry] ASC)
);


GO

