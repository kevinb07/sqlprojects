create procedure [sp_MSupd_GBOCPR]
		@c1 int = NULL,
		@c2 nvarchar(15) = NULL,
		@c3 nvarchar(50) = NULL,
		@c4 nvarchar(90) = NULL,
		@c5 nvarchar(254) = NULL,
		@c6 nvarchar(50) = NULL,
		@c7 nvarchar(50) = NULL,
		@c8 nvarchar(50) = NULL,
		@c9 nvarchar(50) = NULL,
		@c10 nvarchar(100) = NULL,
		@c11 nvarchar(30) = NULL,
		@c12 nvarchar(100) = NULL,
		@c13 nvarchar(100) = NULL,
		@c14 char(1) = NULL,
		@c15 smallint = NULL,
		@c16 nvarchar(8) = NULL,
		@c17 int = NULL,
		@c18 nvarchar(20) = NULL,
		@c19 nvarchar(100) = NULL,
		@c20 datetime = NULL,
		@c21 char(1) = NULL,
		@c22 nvarchar(50) = NULL,
		@c23 datetime = NULL,
		@c24 int = NULL,
		@c25 nvarchar(10) = NULL,
		@c26 nvarchar(100) = NULL,
		@c27 char(1) = NULL,
		@c28 nvarchar(50) = NULL,
		@c29 nvarchar(50) = NULL,
		@c30 nvarchar(50) = NULL,
		@c31 nvarchar(3) = NULL,
		@c32 nvarchar(100) = NULL,
		@c33 nvarchar(100) = NULL,
		@c34 nvarchar(3) = NULL,
		@c35 char(1) = NULL,
		@c36 nvarchar(20) = NULL,
		@c37 char(1) = NULL,
		@c38 nvarchar(16) = NULL,
		@c39 nvarchar(100) = NULL,
		@c40 nvarchar(3) = NULL,
		@c41 nvarchar(4) = NULL,
		@c42 nvarchar(100) = NULL,
		@c43 nvarchar(3) = NULL,
		@c44 nvarchar(4) = NULL,
		@c45 char(1) = NULL,
		@c46 nvarchar(100) = NULL,
		@c47 char(1) = NULL,
		@c48 char(1) = NULL,
		@c49 datetime = NULL,
		@c50 int = NULL,
		@c51 nvarchar(100) = NULL,
		@c52 nvarchar(50) = NULL,
		@c53 char(1) = NULL,
		@c54 nvarchar(3) = NULL,
		@c55 ntext = NULL,
		@c56 nvarchar(15) = NULL,
		@c57 ntext = NULL,
		@pkc1 int = NULL,
		@bitmap binary(8)
as
begin  
	declare @primarykey_text nvarchar(100) = ''
if (substring(@bitmap,1,1) & 1 = 1)
begin 

update [GB].[OCPR] set
		[CntctCode] = case substring(@bitmap,1,1) & 1 when 1 then @c1 else [CntctCode] end,
		[CardCode] = case substring(@bitmap,1,1) & 2 when 2 then @c2 else [CardCode] end,
		[Name] = case substring(@bitmap,1,1) & 4 when 4 then @c3 else [Name] end,
		[Position] = case substring(@bitmap,1,1) & 8 when 8 then @c4 else [Position] end,
		[Address] = case substring(@bitmap,1,1) & 16 when 16 then @c5 else [Address] end,
		[Tel1] = case substring(@bitmap,1,1) & 32 when 32 then @c6 else [Tel1] end,
		[Tel2] = case substring(@bitmap,1,1) & 64 when 64 then @c7 else [Tel2] end,
		[Cellolar] = case substring(@bitmap,1,1) & 128 when 128 then @c8 else [Cellolar] end,
		[Fax] = case substring(@bitmap,2,1) & 1 when 1 then @c9 else [Fax] end,
		[E_MailL] = case substring(@bitmap,2,1) & 2 when 2 then @c10 else [E_MailL] end,
		[Pager] = case substring(@bitmap,2,1) & 4 when 4 then @c11 else [Pager] end,
		[Notes1] = case substring(@bitmap,2,1) & 8 when 8 then @c12 else [Notes1] end,
		[Notes2] = case substring(@bitmap,2,1) & 16 when 16 then @c13 else [Notes2] end,
		[DataSource] = case substring(@bitmap,2,1) & 32 when 32 then @c14 else [DataSource] end,
		[UserSign] = case substring(@bitmap,2,1) & 64 when 64 then @c15 else [UserSign] end,
		[Password] = case substring(@bitmap,2,1) & 128 when 128 then @c16 else [Password] end,
		[LogInstanc] = case substring(@bitmap,3,1) & 1 when 1 then @c17 else [LogInstanc] end,
		[ObjType] = case substring(@bitmap,3,1) & 2 when 2 then @c18 else [ObjType] end,
		[BirthPlace] = case substring(@bitmap,3,1) & 4 when 4 then @c19 else [BirthPlace] end,
		[BirthDate] = case substring(@bitmap,3,1) & 8 when 8 then @c20 else [BirthDate] end,
		[Gender] = case substring(@bitmap,3,1) & 16 when 16 then @c21 else [Gender] end,
		[Profession] = case substring(@bitmap,3,1) & 32 when 32 then @c22 else [Profession] end,
		[updateDate] = case substring(@bitmap,3,1) & 64 when 64 then @c23 else [updateDate] end,
		[updateTime] = case substring(@bitmap,3,1) & 128 when 128 then @c24 else [updateTime] end,
		[Title] = case substring(@bitmap,4,1) & 1 when 1 then @c25 else [Title] end,
		[BirthCity] = case substring(@bitmap,4,1) & 2 when 2 then @c26 else [BirthCity] end,
		[Active] = case substring(@bitmap,4,1) & 4 when 4 then @c27 else [Active] end,
		[FirstName] = case substring(@bitmap,4,1) & 8 when 8 then @c28 else [FirstName] end,
		[MiddleName] = case substring(@bitmap,4,1) & 16 when 16 then @c29 else [MiddleName] end,
		[LastName] = case substring(@bitmap,4,1) & 32 when 32 then @c30 else [LastName] end,
		[BirthState] = case substring(@bitmap,4,1) & 64 when 64 then @c31 else [BirthState] end,
		[ResidCity] = case substring(@bitmap,4,1) & 128 when 128 then @c32 else [ResidCity] end,
		[ResidCntry] = case substring(@bitmap,5,1) & 1 when 1 then @c33 else [ResidCntry] end,
		[ResidState] = case substring(@bitmap,5,1) & 2 when 2 then @c34 else [ResidState] end,
		[NFeRcpn] = case substring(@bitmap,5,1) & 4 when 4 then @c35 else [NFeRcpn] end,
		[EmlGrpCode] = case substring(@bitmap,5,1) & 8 when 8 then @c36 else [EmlGrpCode] end,
		[BlockComm] = case substring(@bitmap,5,1) & 16 when 16 then @c37 else [BlockComm] end,
		[FiscalCode] = case substring(@bitmap,5,1) & 32 when 32 then @c38 else [FiscalCode] end,
		[CtyPrvsYr] = case substring(@bitmap,5,1) & 64 when 64 then @c39 else [CtyPrvsYr] end,
		[SttPrvsYr] = case substring(@bitmap,5,1) & 128 when 128 then @c40 else [SttPrvsYr] end,
		[CtyCdPrvsY] = case substring(@bitmap,6,1) & 1 when 1 then @c41 else [CtyCdPrvsY] end,
		[CtyCurYr] = case substring(@bitmap,6,1) & 2 when 2 then @c42 else [CtyCurYr] end,
		[SttCurYr] = case substring(@bitmap,6,1) & 4 when 4 then @c43 else [SttCurYr] end,
		[CtyCdCurYr] = case substring(@bitmap,6,1) & 8 when 8 then @c44 else [CtyCdCurYr] end,
		[NotResdSch] = case substring(@bitmap,6,1) & 16 when 16 then @c45 else [NotResdSch] end,
		[CtyFsnCode] = case substring(@bitmap,6,1) & 32 when 32 then @c46 else [CtyFsnCode] end,
		[NaturalPer] = case substring(@bitmap,6,1) & 64 when 64 then @c47 else [NaturalPer] end,
		[DPPStatus] = case substring(@bitmap,6,1) & 128 when 128 then @c48 else [DPPStatus] end,
		[CreateDate] = case substring(@bitmap,7,1) & 1 when 1 then @c49 else [CreateDate] end,
		[CreateTS] = case substring(@bitmap,7,1) & 2 when 2 then @c50 else [CreateTS] end,
		[EncryptIV] = case substring(@bitmap,7,1) & 4 when 4 then @c51 else [EncryptIV] end,
		[CnnectAddr] = case substring(@bitmap,7,1) & 8 when 8 then @c52 else [CnnectAddr] end,
		[CnAddrType] = case substring(@bitmap,7,1) & 16 when 16 then @c53 else [CnAddrType] end,
		[Frgncntry] = case substring(@bitmap,7,1) & 32 when 32 then @c54 else [Frgncntry] end,
		[EnGender] = case substring(@bitmap,7,1) & 64 when 64 then @c55 else [EnGender] end,
		[GenderEx] = case substring(@bitmap,7,1) & 128 when 128 then @c56 else [GenderEx] end,
		[EnGenderEx] = case substring(@bitmap,8,1) & 1 when 1 then @c57 else [EnGenderEx] end
	where [CntctCode] = @pkc1
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[CntctCode] = ' + convert(nvarchar(100),@pkc1,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[GB].[OCPR]', @param2=@primarykey_text, @param3=13233 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end  
else
begin 

update [GB].[OCPR] set
		[CardCode] = case substring(@bitmap,1,1) & 2 when 2 then @c2 else [CardCode] end,
		[Name] = case substring(@bitmap,1,1) & 4 when 4 then @c3 else [Name] end,
		[Position] = case substring(@bitmap,1,1) & 8 when 8 then @c4 else [Position] end,
		[Address] = case substring(@bitmap,1,1) & 16 when 16 then @c5 else [Address] end,
		[Tel1] = case substring(@bitmap,1,1) & 32 when 32 then @c6 else [Tel1] end,
		[Tel2] = case substring(@bitmap,1,1) & 64 when 64 then @c7 else [Tel2] end,
		[Cellolar] = case substring(@bitmap,1,1) & 128 when 128 then @c8 else [Cellolar] end,
		[Fax] = case substring(@bitmap,2,1) & 1 when 1 then @c9 else [Fax] end,
		[E_MailL] = case substring(@bitmap,2,1) & 2 when 2 then @c10 else [E_MailL] end,
		[Pager] = case substring(@bitmap,2,1) & 4 when 4 then @c11 else [Pager] end,
		[Notes1] = case substring(@bitmap,2,1) & 8 when 8 then @c12 else [Notes1] end,
		[Notes2] = case substring(@bitmap,2,1) & 16 when 16 then @c13 else [Notes2] end,
		[DataSource] = case substring(@bitmap,2,1) & 32 when 32 then @c14 else [DataSource] end,
		[UserSign] = case substring(@bitmap,2,1) & 64 when 64 then @c15 else [UserSign] end,
		[Password] = case substring(@bitmap,2,1) & 128 when 128 then @c16 else [Password] end,
		[LogInstanc] = case substring(@bitmap,3,1) & 1 when 1 then @c17 else [LogInstanc] end,
		[ObjType] = case substring(@bitmap,3,1) & 2 when 2 then @c18 else [ObjType] end,
		[BirthPlace] = case substring(@bitmap,3,1) & 4 when 4 then @c19 else [BirthPlace] end,
		[BirthDate] = case substring(@bitmap,3,1) & 8 when 8 then @c20 else [BirthDate] end,
		[Gender] = case substring(@bitmap,3,1) & 16 when 16 then @c21 else [Gender] end,
		[Profession] = case substring(@bitmap,3,1) & 32 when 32 then @c22 else [Profession] end,
		[updateDate] = case substring(@bitmap,3,1) & 64 when 64 then @c23 else [updateDate] end,
		[updateTime] = case substring(@bitmap,3,1) & 128 when 128 then @c24 else [updateTime] end,
		[Title] = case substring(@bitmap,4,1) & 1 when 1 then @c25 else [Title] end,
		[BirthCity] = case substring(@bitmap,4,1) & 2 when 2 then @c26 else [BirthCity] end,
		[Active] = case substring(@bitmap,4,1) & 4 when 4 then @c27 else [Active] end,
		[FirstName] = case substring(@bitmap,4,1) & 8 when 8 then @c28 else [FirstName] end,
		[MiddleName] = case substring(@bitmap,4,1) & 16 when 16 then @c29 else [MiddleName] end,
		[LastName] = case substring(@bitmap,4,1) & 32 when 32 then @c30 else [LastName] end,
		[BirthState] = case substring(@bitmap,4,1) & 64 when 64 then @c31 else [BirthState] end,
		[ResidCity] = case substring(@bitmap,4,1) & 128 when 128 then @c32 else [ResidCity] end,
		[ResidCntry] = case substring(@bitmap,5,1) & 1 when 1 then @c33 else [ResidCntry] end,
		[ResidState] = case substring(@bitmap,5,1) & 2 when 2 then @c34 else [ResidState] end,
		[NFeRcpn] = case substring(@bitmap,5,1) & 4 when 4 then @c35 else [NFeRcpn] end,
		[EmlGrpCode] = case substring(@bitmap,5,1) & 8 when 8 then @c36 else [EmlGrpCode] end,
		[BlockComm] = case substring(@bitmap,5,1) & 16 when 16 then @c37 else [BlockComm] end,
		[FiscalCode] = case substring(@bitmap,5,1) & 32 when 32 then @c38 else [FiscalCode] end,
		[CtyPrvsYr] = case substring(@bitmap,5,1) & 64 when 64 then @c39 else [CtyPrvsYr] end,
		[SttPrvsYr] = case substring(@bitmap,5,1) & 128 when 128 then @c40 else [SttPrvsYr] end,
		[CtyCdPrvsY] = case substring(@bitmap,6,1) & 1 when 1 then @c41 else [CtyCdPrvsY] end,
		[CtyCurYr] = case substring(@bitmap,6,1) & 2 when 2 then @c42 else [CtyCurYr] end,
		[SttCurYr] = case substring(@bitmap,6,1) & 4 when 4 then @c43 else [SttCurYr] end,
		[CtyCdCurYr] = case substring(@bitmap,6,1) & 8 when 8 then @c44 else [CtyCdCurYr] end,
		[NotResdSch] = case substring(@bitmap,6,1) & 16 when 16 then @c45 else [NotResdSch] end,
		[CtyFsnCode] = case substring(@bitmap,6,1) & 32 when 32 then @c46 else [CtyFsnCode] end,
		[NaturalPer] = case substring(@bitmap,6,1) & 64 when 64 then @c47 else [NaturalPer] end,
		[DPPStatus] = case substring(@bitmap,6,1) & 128 when 128 then @c48 else [DPPStatus] end,
		[CreateDate] = case substring(@bitmap,7,1) & 1 when 1 then @c49 else [CreateDate] end,
		[CreateTS] = case substring(@bitmap,7,1) & 2 when 2 then @c50 else [CreateTS] end,
		[EncryptIV] = case substring(@bitmap,7,1) & 4 when 4 then @c51 else [EncryptIV] end,
		[CnnectAddr] = case substring(@bitmap,7,1) & 8 when 8 then @c52 else [CnnectAddr] end,
		[CnAddrType] = case substring(@bitmap,7,1) & 16 when 16 then @c53 else [CnAddrType] end,
		[Frgncntry] = case substring(@bitmap,7,1) & 32 when 32 then @c54 else [Frgncntry] end,
		[EnGender] = case substring(@bitmap,7,1) & 64 when 64 then @c55 else [EnGender] end,
		[GenderEx] = case substring(@bitmap,7,1) & 128 when 128 then @c56 else [GenderEx] end,
		[EnGenderEx] = case substring(@bitmap,8,1) & 1 when 1 then @c57 else [EnGenderEx] end
	where [CntctCode] = @pkc1
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[CntctCode] = ' + convert(nvarchar(100),@pkc1,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[GB].[OCPR]', @param2=@primarykey_text, @param3=13233 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end 
end

GO

