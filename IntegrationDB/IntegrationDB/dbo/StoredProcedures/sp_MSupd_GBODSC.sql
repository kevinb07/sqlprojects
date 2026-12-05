create procedure [sp_MSupd_GBODSC]
		@c1 nvarchar(30) = NULL,
		@c2 nvarchar(250) = NULL,
		@c3 nvarchar(50) = NULL,
		@c4 nvarchar(50) = NULL,
		@c5 int = NULL,
		@c6 char(1) = NULL,
		@c7 char(1) = NULL,
		@c8 smallint = NULL,
		@c9 nvarchar(50) = NULL,
		@c10 nvarchar(50) = NULL,
		@c11 nvarchar(3) = NULL,
		@c12 char(1) = NULL,
		@c13 nvarchar(50) = NULL,
		@c14 int = NULL,
		@c15 int = NULL,
		@c16 int = NULL,
		@c17 char(1) = NULL,
		@c18 char(1) = NULL,
		@c19 int = NULL,
		@c20 char(1) = NULL,
		@c21 nvarchar(32) = NULL,
		@c22 nvarchar(100) = NULL,
		@c23 ntext = NULL,
		@c24 char(1) = NULL,
		@pkc1 int = NULL,
		@bitmap binary(3)
as
begin  
	declare @primarykey_text nvarchar(100) = ''
if (substring(@bitmap,2,1) & 32 = 32)
begin 

update [GB].[ODSC] set
		[BankCode] = case substring(@bitmap,1,1) & 1 when 1 then @c1 else [BankCode] end,
		[BankName] = case substring(@bitmap,1,1) & 2 when 2 then @c2 else [BankName] end,
		[DfltAcct] = case substring(@bitmap,1,1) & 4 when 4 then @c3 else [DfltAcct] end,
		[DfltBranch] = case substring(@bitmap,1,1) & 8 when 8 then @c4 else [DfltBranch] end,
		[NextChckNo] = case substring(@bitmap,1,1) & 16 when 16 then @c5 else [NextChckNo] end,
		[Locked] = case substring(@bitmap,1,1) & 32 when 32 then @c6 else [Locked] end,
		[DataSource] = case substring(@bitmap,1,1) & 64 when 64 then @c7 else [DataSource] end,
		[UserSign] = case substring(@bitmap,1,1) & 128 when 128 then @c8 else [UserSign] end,
		[SwiftNum] = case substring(@bitmap,2,1) & 1 when 1 then @c9 else [SwiftNum] end,
		[IBAN] = case substring(@bitmap,2,1) & 2 when 2 then @c10 else [IBAN] end,
		[CountryCod] = case substring(@bitmap,2,1) & 4 when 4 then @c11 else [CountryCod] end,
		[PostOffice] = case substring(@bitmap,2,1) & 8 when 8 then @c12 else [PostOffice] end,
		[AliasName] = case substring(@bitmap,2,1) & 16 when 16 then @c13 else [AliasName] end,
		[AbsEntry] = case substring(@bitmap,2,1) & 32 when 32 then @c14 else [AbsEntry] end,
		[DfltActKey] = case substring(@bitmap,2,1) & 64 when 64 then @c15 else [DfltActKey] end,
		[NextNum] = case substring(@bitmap,2,1) & 128 when 128 then @c16 else [NextNum] end,
		[BsPstDate] = case substring(@bitmap,3,1) & 1 when 1 then @c17 else [BsPstDate] end,
		[BsValDate] = case substring(@bitmap,3,1) & 2 when 2 then @c18 else [BsValDate] end,
		[BnkOpCode] = case substring(@bitmap,3,1) & 4 when 4 then @c19 else [BnkOpCode] end,
		[BsDocDate] = case substring(@bitmap,3,1) & 8 when 8 then @c20 else [BsDocDate] end,
		[TaxIdNum] = case substring(@bitmap,3,1) & 16 when 16 then @c21 else [TaxIdNum] end,
		[EncryptIV] = case substring(@bitmap,3,1) & 32 when 32 then @c22 else [EncryptIV] end,
		[EnDfltAcct] = case substring(@bitmap,3,1) & 64 when 64 then @c23 else [EnDfltAcct] end,
		[DigPayment] = case substring(@bitmap,3,1) & 128 when 128 then @c24 else [DigPayment] end
	where [AbsEntry] = @pkc1
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[AbsEntry] = ' + convert(nvarchar(100),@pkc1,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[GB].[ODSC]', @param2=@primarykey_text, @param3=13233 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end  
else
begin 

update [GB].[ODSC] set
		[BankCode] = case substring(@bitmap,1,1) & 1 when 1 then @c1 else [BankCode] end,
		[BankName] = case substring(@bitmap,1,1) & 2 when 2 then @c2 else [BankName] end,
		[DfltAcct] = case substring(@bitmap,1,1) & 4 when 4 then @c3 else [DfltAcct] end,
		[DfltBranch] = case substring(@bitmap,1,1) & 8 when 8 then @c4 else [DfltBranch] end,
		[NextChckNo] = case substring(@bitmap,1,1) & 16 when 16 then @c5 else [NextChckNo] end,
		[Locked] = case substring(@bitmap,1,1) & 32 when 32 then @c6 else [Locked] end,
		[DataSource] = case substring(@bitmap,1,1) & 64 when 64 then @c7 else [DataSource] end,
		[UserSign] = case substring(@bitmap,1,1) & 128 when 128 then @c8 else [UserSign] end,
		[SwiftNum] = case substring(@bitmap,2,1) & 1 when 1 then @c9 else [SwiftNum] end,
		[IBAN] = case substring(@bitmap,2,1) & 2 when 2 then @c10 else [IBAN] end,
		[CountryCod] = case substring(@bitmap,2,1) & 4 when 4 then @c11 else [CountryCod] end,
		[PostOffice] = case substring(@bitmap,2,1) & 8 when 8 then @c12 else [PostOffice] end,
		[AliasName] = case substring(@bitmap,2,1) & 16 when 16 then @c13 else [AliasName] end,
		[DfltActKey] = case substring(@bitmap,2,1) & 64 when 64 then @c15 else [DfltActKey] end,
		[NextNum] = case substring(@bitmap,2,1) & 128 when 128 then @c16 else [NextNum] end,
		[BsPstDate] = case substring(@bitmap,3,1) & 1 when 1 then @c17 else [BsPstDate] end,
		[BsValDate] = case substring(@bitmap,3,1) & 2 when 2 then @c18 else [BsValDate] end,
		[BnkOpCode] = case substring(@bitmap,3,1) & 4 when 4 then @c19 else [BnkOpCode] end,
		[BsDocDate] = case substring(@bitmap,3,1) & 8 when 8 then @c20 else [BsDocDate] end,
		[TaxIdNum] = case substring(@bitmap,3,1) & 16 when 16 then @c21 else [TaxIdNum] end,
		[EncryptIV] = case substring(@bitmap,3,1) & 32 when 32 then @c22 else [EncryptIV] end,
		[EnDfltAcct] = case substring(@bitmap,3,1) & 64 when 64 then @c23 else [EnDfltAcct] end,
		[DigPayment] = case substring(@bitmap,3,1) & 128 when 128 then @c24 else [DigPayment] end
	where [AbsEntry] = @pkc1
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[AbsEntry] = ' + convert(nvarchar(100),@pkc1,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[GB].[ODSC]', @param2=@primarykey_text, @param3=13233 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end 
end

GO

