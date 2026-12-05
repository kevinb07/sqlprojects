create procedure [sp_MSupd_GBOCRY]
		@c1 nvarchar(3) = NULL,
		@c2 nvarchar(100) = NULL,
		@c3 smallint = NULL,
		@c4 smallint = NULL,
		@c5 char(1) = NULL,
		@c6 nvarchar(3) = NULL,
		@c7 smallint = NULL,
		@c8 int = NULL,
		@c9 int = NULL,
		@c10 int = NULL,
		@c11 int = NULL,
		@c12 nvarchar(3) = NULL,
		@c13 char(1) = NULL,
		@c14 char(1) = NULL,
		@c15 nvarchar(3) = NULL,
		@c16 nvarchar(4) = NULL,
		@c17 nvarchar(3) = NULL,
		@c18 char(1) = NULL,
		@c19 char(1) = NULL,
		@c20 nvarchar(2) = NULL,
		@c21 nvarchar(3) = NULL,
		@c22 nvarchar(3) = NULL,
		@pkc1 nvarchar(3) = NULL,
		@bitmap binary(3)
as
begin  
	declare @primarykey_text nvarchar(100) = ''
if (substring(@bitmap,1,1) & 1 = 1)
begin 

update [GB].[OCRY] set
		[Code] = case substring(@bitmap,1,1) & 1 when 1 then @c1 else [Code] end,
		[Name] = case substring(@bitmap,1,1) & 2 when 2 then @c2 else [Name] end,
		[AddrFormat] = case substring(@bitmap,1,1) & 4 when 4 then @c3 else [AddrFormat] end,
		[UserSign] = case substring(@bitmap,1,1) & 8 when 8 then @c4 else [UserSign] end,
		[IsEC] = case substring(@bitmap,1,1) & 16 when 16 then @c5 else [IsEC] end,
		[ReportCode] = case substring(@bitmap,1,1) & 32 when 32 then @c6 else [ReportCode] end,
		[TaxIdDigts] = case substring(@bitmap,1,1) & 64 when 64 then @c7 else [TaxIdDigts] end,
		[BnkCodDgts] = case substring(@bitmap,1,1) & 128 when 128 then @c8 else [BnkCodDgts] end,
		[BnkBchDgts] = case substring(@bitmap,2,1) & 1 when 1 then @c9 else [BnkBchDgts] end,
		[BnkActDgts] = case substring(@bitmap,2,1) & 2 when 2 then @c10 else [BnkActDgts] end,
		[BnkCtKDgts] = case substring(@bitmap,2,1) & 4 when 4 then @c11 else [BnkCtKDgts] end,
		[ValDomAcct] = case substring(@bitmap,2,1) & 8 when 8 then @c12 else [ValDomAcct] end,
		[ValIban] = case substring(@bitmap,2,1) & 16 when 16 then @c13 else [ValIban] end,
		[IsBlackLst] = case substring(@bitmap,2,1) & 32 when 32 then @c14 else [IsBlackLst] end,
		[UICCode] = case substring(@bitmap,2,1) & 64 when 64 then @c15 else [UICCode] end,
		[CntCodNum] = case substring(@bitmap,2,1) & 128 when 128 then @c16 else [CntCodNum] end,
		[Siscomex] = case substring(@bitmap,3,1) & 1 when 1 then @c17 else [Siscomex] end,
		[IsIntraS] = case substring(@bitmap,3,1) & 2 when 2 then @c18 else [IsIntraS] end,
		[EAEU] = case substring(@bitmap,3,1) & 4 when 4 then @c19 else [EAEU] end,
		[ISO2Code] = case substring(@bitmap,3,1) & 8 when 8 then @c20 else [ISO2Code] end,
		[ISO3Code] = case substring(@bitmap,3,1) & 16 when 16 then @c21 else [ISO3Code] end,
		[ISONumeric] = case substring(@bitmap,3,1) & 32 when 32 then @c22 else [ISONumeric] end
	where [Code] = @pkc1
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[Code] = ' + convert(nvarchar(100),@pkc1,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[GB].[OCRY]', @param2=@primarykey_text, @param3=13233 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end  
else
begin 

update [GB].[OCRY] set
		[Name] = case substring(@bitmap,1,1) & 2 when 2 then @c2 else [Name] end,
		[AddrFormat] = case substring(@bitmap,1,1) & 4 when 4 then @c3 else [AddrFormat] end,
		[UserSign] = case substring(@bitmap,1,1) & 8 when 8 then @c4 else [UserSign] end,
		[IsEC] = case substring(@bitmap,1,1) & 16 when 16 then @c5 else [IsEC] end,
		[ReportCode] = case substring(@bitmap,1,1) & 32 when 32 then @c6 else [ReportCode] end,
		[TaxIdDigts] = case substring(@bitmap,1,1) & 64 when 64 then @c7 else [TaxIdDigts] end,
		[BnkCodDgts] = case substring(@bitmap,1,1) & 128 when 128 then @c8 else [BnkCodDgts] end,
		[BnkBchDgts] = case substring(@bitmap,2,1) & 1 when 1 then @c9 else [BnkBchDgts] end,
		[BnkActDgts] = case substring(@bitmap,2,1) & 2 when 2 then @c10 else [BnkActDgts] end,
		[BnkCtKDgts] = case substring(@bitmap,2,1) & 4 when 4 then @c11 else [BnkCtKDgts] end,
		[ValDomAcct] = case substring(@bitmap,2,1) & 8 when 8 then @c12 else [ValDomAcct] end,
		[ValIban] = case substring(@bitmap,2,1) & 16 when 16 then @c13 else [ValIban] end,
		[IsBlackLst] = case substring(@bitmap,2,1) & 32 when 32 then @c14 else [IsBlackLst] end,
		[UICCode] = case substring(@bitmap,2,1) & 64 when 64 then @c15 else [UICCode] end,
		[CntCodNum] = case substring(@bitmap,2,1) & 128 when 128 then @c16 else [CntCodNum] end,
		[Siscomex] = case substring(@bitmap,3,1) & 1 when 1 then @c17 else [Siscomex] end,
		[IsIntraS] = case substring(@bitmap,3,1) & 2 when 2 then @c18 else [IsIntraS] end,
		[EAEU] = case substring(@bitmap,3,1) & 4 when 4 then @c19 else [EAEU] end,
		[ISO2Code] = case substring(@bitmap,3,1) & 8 when 8 then @c20 else [ISO2Code] end,
		[ISO3Code] = case substring(@bitmap,3,1) & 16 when 16 then @c21 else [ISO3Code] end,
		[ISONumeric] = case substring(@bitmap,3,1) & 32 when 32 then @c22 else [ISONumeric] end
	where [Code] = @pkc1
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[Code] = ' + convert(nvarchar(100),@pkc1,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[GB].[OCRY]', @param2=@primarykey_text, @param3=13233 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end 
end

GO

