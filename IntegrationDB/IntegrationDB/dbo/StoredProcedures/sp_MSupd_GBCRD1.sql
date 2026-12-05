create procedure [sp_MSupd_GBCRD1]
		@c1 nvarchar(50) = NULL,
		@c2 nvarchar(15) = NULL,
		@c3 nvarchar(100) = NULL,
		@c4 nvarchar(100) = NULL,
		@c5 nvarchar(20) = NULL,
		@c6 nvarchar(100) = NULL,
		@c7 nvarchar(100) = NULL,
		@c8 nvarchar(3) = NULL,
		@c9 nvarchar(3) = NULL,
		@c10 smallint = NULL,
		@c11 int = NULL,
		@c12 nvarchar(20) = NULL,
		@c13 nvarchar(32) = NULL,
		@c14 int = NULL,
		@c15 nvarchar(8) = NULL,
		@c16 ntext = NULL,
		@c17 char(1) = NULL,
		@c18 nvarchar(50) = NULL,
		@c19 nvarchar(50) = NULL,
		@c20 nvarchar(100) = NULL,
		@c21 nvarchar(100) = NULL,
		@c22 nvarchar(200) = NULL,
		@c23 nvarchar(32) = NULL,
		@c24 nvarchar(50) = NULL,
		@c25 nvarchar(50) = NULL,
		@c26 nvarchar(100) = NULL,
		@c27 nvarchar(3) = NULL,
		@c28 char(1) = NULL,
		@c29 nvarchar(15) = NULL,
		@c30 int = NULL,
		@c31 datetime = NULL,
		@c32 int = NULL,
		@c33 nvarchar(100) = NULL,
		@c34 nvarchar(2) = NULL,
		@c35 datetime = NULL,
		@c36 int = NULL,
		@c37 nvarchar(254) = NULL,
		@c38 nvarchar(254) = NULL,
		@c39 ntext = NULL,
		@c40 ntext = NULL,
		@c41 char(1) = NULL,
		@c42 char(1) = NULL,
		@c43 nvarchar(32) = NULL,
		@c44 nvarchar(100) = NULL,
		@c45 nvarchar(20) = NULL,
		@pkc2 nvarchar(50) = NULL,
		@pkc1 nvarchar(15) = NULL,
		@pkc3 char(1) = NULL,
		@bitmap binary(6)
as
begin  
	declare @primarykey_text nvarchar(100) = ''
if (substring(@bitmap,1,1) & 2 = 2) or
 (substring(@bitmap,1,1) & 1 = 1) or
 (substring(@bitmap,3,1) & 1 = 1)
begin 
if @pkc3 is null
     set @pkc3 = ('S')
update [GB].[CRD1] set
		[Address] = case substring(@bitmap,1,1) & 1 when 1 then @c1 else [Address] end,
		[CardCode] = case substring(@bitmap,1,1) & 2 when 2 then @c2 else [CardCode] end,
		[Street] = case substring(@bitmap,1,1) & 4 when 4 then @c3 else [Street] end,
		[Block] = case substring(@bitmap,1,1) & 8 when 8 then @c4 else [Block] end,
		[ZipCode] = case substring(@bitmap,1,1) & 16 when 16 then @c5 else [ZipCode] end,
		[City] = case substring(@bitmap,1,1) & 32 when 32 then @c6 else [City] end,
		[County] = case substring(@bitmap,1,1) & 64 when 64 then @c7 else [County] end,
		[Country] = case substring(@bitmap,1,1) & 128 when 128 then @c8 else [Country] end,
		[State] = case substring(@bitmap,2,1) & 1 when 1 then @c9 else [State] end,
		[UserSign] = case substring(@bitmap,2,1) & 2 when 2 then @c10 else [UserSign] end,
		[LogInstanc] = case substring(@bitmap,2,1) & 4 when 4 then @c11 else [LogInstanc] end,
		[ObjType] = case substring(@bitmap,2,1) & 8 when 8 then @c12 else [ObjType] end,
		[LicTradNum] = case substring(@bitmap,2,1) & 16 when 16 then @c13 else [LicTradNum] end,
		[LineNum] = case substring(@bitmap,2,1) & 32 when 32 then @c14 else [LineNum] end,
		[TaxCode] = case substring(@bitmap,2,1) & 64 when 64 then @c15 else [TaxCode] end,
		[Building] = case substring(@bitmap,2,1) & 128 when 128 then @c16 else [Building] end,
		[AdresType] = case substring(@bitmap,3,1) & 1 when 1 then @c17 else [AdresType] end,
		[Address2] = case substring(@bitmap,3,1) & 2 when 2 then @c18 else [Address2] end,
		[Address3] = case substring(@bitmap,3,1) & 4 when 4 then @c19 else [Address3] end,
		[AddrType] = case substring(@bitmap,3,1) & 8 when 8 then @c20 else [AddrType] end,
		[StreetNo] = case substring(@bitmap,3,1) & 16 when 16 then @c21 else [StreetNo] end,
		[AltCrdName] = case substring(@bitmap,3,1) & 32 when 32 then @c22 else [AltCrdName] end,
		[AltTaxId] = case substring(@bitmap,3,1) & 64 when 64 then @c23 else [AltTaxId] end,
		[TaxOffice] = case substring(@bitmap,3,1) & 128 when 128 then @c24 else [TaxOffice] end,
		[GlblLocNum] = case substring(@bitmap,4,1) & 1 when 1 then @c25 else [GlblLocNum] end,
		[Ntnlty] = case substring(@bitmap,4,1) & 2 when 2 then @c26 else [Ntnlty] end,
		[DIOTNat] = case substring(@bitmap,4,1) & 4 when 4 then @c27 else [DIOTNat] end,
		[TaaSEnbl] = case substring(@bitmap,4,1) & 8 when 8 then @c28 else [TaaSEnbl] end,
		[GSTRegnNo] = case substring(@bitmap,4,1) & 16 when 16 then @c29 else [GSTRegnNo] end,
		[GSTType] = case substring(@bitmap,4,1) & 32 when 32 then @c30 else [GSTType] end,
		[CreateDate] = case substring(@bitmap,4,1) & 64 when 64 then @c31 else [CreateDate] end,
		[CreateTS] = case substring(@bitmap,4,1) & 128 when 128 then @c32 else [CreateTS] end,
		[EncryptIV] = case substring(@bitmap,5,1) & 1 when 1 then @c33 else [EncryptIV] end,
		[MYFType] = case substring(@bitmap,5,1) & 2 when 2 then @c34 else [MYFType] end,
		[VatResDate] = case substring(@bitmap,5,1) & 4 when 4 then @c35 else [VatResDate] end,
		[VatResCode] = case substring(@bitmap,5,1) & 8 when 8 then @c36 else [VatResCode] end,
		[VatResName] = case substring(@bitmap,5,1) & 16 when 16 then @c37 else [VatResName] end,
		[VatResAddr] = case substring(@bitmap,5,1) & 32 when 32 then @c38 else [VatResAddr] end,
		[EnNtnlty] = case substring(@bitmap,5,1) & 64 when 64 then @c39 else [EnNtnlty] end,
		[EnLicTradN] = case substring(@bitmap,5,1) & 128 when 128 then @c40 else [EnLicTradN] end,
		[Active] = case substring(@bitmap,6,1) & 1 when 1 then @c41 else [Active] end,
		[AlwChInAdd] = case substring(@bitmap,6,1) & 2 when 2 then @c42 else [AlwChInAdd] end,
		[SiretNo] = case substring(@bitmap,6,1) & 4 when 4 then @c43 else [SiretNo] end,
		[RoutingCod] = case substring(@bitmap,6,1) & 8 when 8 then @c44 else [RoutingCod] end,
		[Suffix] = case substring(@bitmap,6,1) & 16 when 16 then @c45 else [Suffix] end
	where [CardCode] = @pkc1
  and [Address] = @pkc2
  and [AdresType] = @pkc3
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[CardCode] = ' + convert(nvarchar(100),@pkc1,1) + ', '
				set @primarykey_text = @primarykey_text + '[Address] = ' + convert(nvarchar(100),@pkc2,1) + ', '
				set @primarykey_text = @primarykey_text + '[AdresType] = ' + convert(nvarchar(100),@pkc3,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[GB].[CRD1]', @param2=@primarykey_text, @param3=13233 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end  
else
begin 
if @pkc3 is null
     set @pkc3 = ('S')
update [GB].[CRD1] set
		[Street] = case substring(@bitmap,1,1) & 4 when 4 then @c3 else [Street] end,
		[Block] = case substring(@bitmap,1,1) & 8 when 8 then @c4 else [Block] end,
		[ZipCode] = case substring(@bitmap,1,1) & 16 when 16 then @c5 else [ZipCode] end,
		[City] = case substring(@bitmap,1,1) & 32 when 32 then @c6 else [City] end,
		[County] = case substring(@bitmap,1,1) & 64 when 64 then @c7 else [County] end,
		[Country] = case substring(@bitmap,1,1) & 128 when 128 then @c8 else [Country] end,
		[State] = case substring(@bitmap,2,1) & 1 when 1 then @c9 else [State] end,
		[UserSign] = case substring(@bitmap,2,1) & 2 when 2 then @c10 else [UserSign] end,
		[LogInstanc] = case substring(@bitmap,2,1) & 4 when 4 then @c11 else [LogInstanc] end,
		[ObjType] = case substring(@bitmap,2,1) & 8 when 8 then @c12 else [ObjType] end,
		[LicTradNum] = case substring(@bitmap,2,1) & 16 when 16 then @c13 else [LicTradNum] end,
		[LineNum] = case substring(@bitmap,2,1) & 32 when 32 then @c14 else [LineNum] end,
		[TaxCode] = case substring(@bitmap,2,1) & 64 when 64 then @c15 else [TaxCode] end,
		[Building] = case substring(@bitmap,2,1) & 128 when 128 then @c16 else [Building] end,
		[Address2] = case substring(@bitmap,3,1) & 2 when 2 then @c18 else [Address2] end,
		[Address3] = case substring(@bitmap,3,1) & 4 when 4 then @c19 else [Address3] end,
		[AddrType] = case substring(@bitmap,3,1) & 8 when 8 then @c20 else [AddrType] end,
		[StreetNo] = case substring(@bitmap,3,1) & 16 when 16 then @c21 else [StreetNo] end,
		[AltCrdName] = case substring(@bitmap,3,1) & 32 when 32 then @c22 else [AltCrdName] end,
		[AltTaxId] = case substring(@bitmap,3,1) & 64 when 64 then @c23 else [AltTaxId] end,
		[TaxOffice] = case substring(@bitmap,3,1) & 128 when 128 then @c24 else [TaxOffice] end,
		[GlblLocNum] = case substring(@bitmap,4,1) & 1 when 1 then @c25 else [GlblLocNum] end,
		[Ntnlty] = case substring(@bitmap,4,1) & 2 when 2 then @c26 else [Ntnlty] end,
		[DIOTNat] = case substring(@bitmap,4,1) & 4 when 4 then @c27 else [DIOTNat] end,
		[TaaSEnbl] = case substring(@bitmap,4,1) & 8 when 8 then @c28 else [TaaSEnbl] end,
		[GSTRegnNo] = case substring(@bitmap,4,1) & 16 when 16 then @c29 else [GSTRegnNo] end,
		[GSTType] = case substring(@bitmap,4,1) & 32 when 32 then @c30 else [GSTType] end,
		[CreateDate] = case substring(@bitmap,4,1) & 64 when 64 then @c31 else [CreateDate] end,
		[CreateTS] = case substring(@bitmap,4,1) & 128 when 128 then @c32 else [CreateTS] end,
		[EncryptIV] = case substring(@bitmap,5,1) & 1 when 1 then @c33 else [EncryptIV] end,
		[MYFType] = case substring(@bitmap,5,1) & 2 when 2 then @c34 else [MYFType] end,
		[VatResDate] = case substring(@bitmap,5,1) & 4 when 4 then @c35 else [VatResDate] end,
		[VatResCode] = case substring(@bitmap,5,1) & 8 when 8 then @c36 else [VatResCode] end,
		[VatResName] = case substring(@bitmap,5,1) & 16 when 16 then @c37 else [VatResName] end,
		[VatResAddr] = case substring(@bitmap,5,1) & 32 when 32 then @c38 else [VatResAddr] end,
		[EnNtnlty] = case substring(@bitmap,5,1) & 64 when 64 then @c39 else [EnNtnlty] end,
		[EnLicTradN] = case substring(@bitmap,5,1) & 128 when 128 then @c40 else [EnLicTradN] end,
		[Active] = case substring(@bitmap,6,1) & 1 when 1 then @c41 else [Active] end,
		[AlwChInAdd] = case substring(@bitmap,6,1) & 2 when 2 then @c42 else [AlwChInAdd] end,
		[SiretNo] = case substring(@bitmap,6,1) & 4 when 4 then @c43 else [SiretNo] end,
		[RoutingCod] = case substring(@bitmap,6,1) & 8 when 8 then @c44 else [RoutingCod] end,
		[Suffix] = case substring(@bitmap,6,1) & 16 when 16 then @c45 else [Suffix] end
	where [CardCode] = @pkc1
  and [Address] = @pkc2
  and [AdresType] = @pkc3
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[CardCode] = ' + convert(nvarchar(100),@pkc1,1) + ', '
				set @primarykey_text = @primarykey_text + '[Address] = ' + convert(nvarchar(100),@pkc2,1) + ', '
				set @primarykey_text = @primarykey_text + '[AdresType] = ' + convert(nvarchar(100),@pkc3,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[GB].[CRD1]', @param2=@primarykey_text, @param3=13233 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end 
end

GO

