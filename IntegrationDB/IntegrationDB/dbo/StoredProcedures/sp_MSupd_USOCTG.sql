create procedure [sp_MSupd_USOCTG]
		@c1 smallint = NULL,
		@c2 nvarchar(100) = NULL,
		@c3 char(1) = NULL,
		@c4 smallint = NULL,
		@c5 smallint = NULL,
		@c6 smallint = NULL,
		@c7 numeric(19,6) = NULL,
		@c8 numeric(19,6) = NULL,
		@c9 numeric(19,6) = NULL,
		@c10 numeric(19,6) = NULL,
		@c11 smallint = NULL,
		@c12 char(1) = NULL,
		@c13 smallint = NULL,
		@c14 numeric(19,6) = NULL,
		@c15 char(1) = NULL,
		@c16 smallint = NULL,
		@c17 char(1) = NULL,
		@c18 nvarchar(20) = NULL,
		@c19 nvarchar(20) = NULL,
		@c20 char(1) = NULL,
		@c21 smallint = NULL,
		@c22 smallint = NULL,
		@c23 char(1) = NULL,
		@c24 char(1) = NULL,
		@c25 char(1) = NULL,
		@c26 smallint = NULL,
		@c27 datetime = NULL,
		@c28 int = NULL,
		@c29 datetime = NULL,
		@c30 char(1) = NULL,
		@c31 char(1) = NULL,
		@pkc1 smallint = NULL,
		@bitmap binary(4)
as
begin  
	declare @primarykey_text nvarchar(100) = ''
if (substring(@bitmap,1,1) & 1 = 1)
begin 

update [US].[OCTG] set
		[GroupNum] = case substring(@bitmap,1,1) & 1 when 1 then @c1 else [GroupNum] end,
		[PymntGroup] = case substring(@bitmap,1,1) & 2 when 2 then @c2 else [PymntGroup] end,
		[PayDuMonth] = case substring(@bitmap,1,1) & 4 when 4 then @c3 else [PayDuMonth] end,
		[ExtraMonth] = case substring(@bitmap,1,1) & 8 when 8 then @c4 else [ExtraMonth] end,
		[ExtraDays] = case substring(@bitmap,1,1) & 16 when 16 then @c5 else [ExtraDays] end,
		[PaymntsNum] = case substring(@bitmap,1,1) & 32 when 32 then @c6 else [PaymntsNum] end,
		[CredLimit] = case substring(@bitmap,1,1) & 64 when 64 then @c7 else [CredLimit] end,
		[VolumDscnt] = case substring(@bitmap,1,1) & 128 when 128 then @c8 else [VolumDscnt] end,
		[LatePyChrg] = case substring(@bitmap,2,1) & 1 when 1 then @c9 else [LatePyChrg] end,
		[ObligLimit] = case substring(@bitmap,2,1) & 2 when 2 then @c10 else [ObligLimit] end,
		[ListNum] = case substring(@bitmap,2,1) & 4 when 4 then @c11 else [ListNum] end,
		[Payments] = case substring(@bitmap,2,1) & 8 when 8 then @c12 else [Payments] end,
		[NumOfPmnts] = case substring(@bitmap,2,1) & 16 when 16 then @c13 else [NumOfPmnts] end,
		[Payment1] = case substring(@bitmap,2,1) & 32 when 32 then @c14 else [Payment1] end,
		[DataSource] = case substring(@bitmap,2,1) & 64 when 64 then @c15 else [DataSource] end,
		[UserSign] = case substring(@bitmap,2,1) & 128 when 128 then @c16 else [UserSign] end,
		[OpenRcpt] = case substring(@bitmap,3,1) & 1 when 1 then @c17 else [OpenRcpt] end,
		[DiscCode] = case substring(@bitmap,3,1) & 2 when 2 then @c18 else [DiscCode] end,
		[DunningCod] = case substring(@bitmap,3,1) & 4 when 4 then @c19 else [DunningCod] end,
		[BslineDate] = case substring(@bitmap,3,1) & 8 when 8 then @c20 else [BslineDate] end,
		[InstNum] = case substring(@bitmap,3,1) & 16 when 16 then @c21 else [InstNum] end,
		[TolDays] = case substring(@bitmap,3,1) & 32 when 32 then @c22 else [TolDays] end,
		[VATFirst] = case substring(@bitmap,3,1) & 64 when 64 then @c23 else [VATFirst] end,
		[CrdMthd] = case substring(@bitmap,3,1) & 128 when 128 then @c24 else [CrdMthd] end,
		[CshRelev] = case substring(@bitmap,4,1) & 1 when 1 then @c25 else [CshRelev] end,
		[UserSign2] = case substring(@bitmap,4,1) & 2 when 2 then @c26 else [UserSign2] end,
		[UpdateDate] = case substring(@bitmap,4,1) & 4 when 4 then @c27 else [UpdateDate] end,
		[LogInstanc] = case substring(@bitmap,4,1) & 8 when 8 then @c28 else [LogInstanc] end,
		[CreateDate] = case substring(@bitmap,4,1) & 16 when 16 then @c29 else [CreateDate] end,
		[PDueMonEnd] = case substring(@bitmap,4,1) & 32 when 32 then @c30 else [PDueMonEnd] end,
		[Active] = case substring(@bitmap,4,1) & 64 when 64 then @c31 else [Active] end
	where [GroupNum] = @pkc1
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[GroupNum] = ' + convert(nvarchar(100),@pkc1,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[US].[OCTG]', @param2=@primarykey_text, @param3=13233 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end  
else
begin 

update [US].[OCTG] set
		[PymntGroup] = case substring(@bitmap,1,1) & 2 when 2 then @c2 else [PymntGroup] end,
		[PayDuMonth] = case substring(@bitmap,1,1) & 4 when 4 then @c3 else [PayDuMonth] end,
		[ExtraMonth] = case substring(@bitmap,1,1) & 8 when 8 then @c4 else [ExtraMonth] end,
		[ExtraDays] = case substring(@bitmap,1,1) & 16 when 16 then @c5 else [ExtraDays] end,
		[PaymntsNum] = case substring(@bitmap,1,1) & 32 when 32 then @c6 else [PaymntsNum] end,
		[CredLimit] = case substring(@bitmap,1,1) & 64 when 64 then @c7 else [CredLimit] end,
		[VolumDscnt] = case substring(@bitmap,1,1) & 128 when 128 then @c8 else [VolumDscnt] end,
		[LatePyChrg] = case substring(@bitmap,2,1) & 1 when 1 then @c9 else [LatePyChrg] end,
		[ObligLimit] = case substring(@bitmap,2,1) & 2 when 2 then @c10 else [ObligLimit] end,
		[ListNum] = case substring(@bitmap,2,1) & 4 when 4 then @c11 else [ListNum] end,
		[Payments] = case substring(@bitmap,2,1) & 8 when 8 then @c12 else [Payments] end,
		[NumOfPmnts] = case substring(@bitmap,2,1) & 16 when 16 then @c13 else [NumOfPmnts] end,
		[Payment1] = case substring(@bitmap,2,1) & 32 when 32 then @c14 else [Payment1] end,
		[DataSource] = case substring(@bitmap,2,1) & 64 when 64 then @c15 else [DataSource] end,
		[UserSign] = case substring(@bitmap,2,1) & 128 when 128 then @c16 else [UserSign] end,
		[OpenRcpt] = case substring(@bitmap,3,1) & 1 when 1 then @c17 else [OpenRcpt] end,
		[DiscCode] = case substring(@bitmap,3,1) & 2 when 2 then @c18 else [DiscCode] end,
		[DunningCod] = case substring(@bitmap,3,1) & 4 when 4 then @c19 else [DunningCod] end,
		[BslineDate] = case substring(@bitmap,3,1) & 8 when 8 then @c20 else [BslineDate] end,
		[InstNum] = case substring(@bitmap,3,1) & 16 when 16 then @c21 else [InstNum] end,
		[TolDays] = case substring(@bitmap,3,1) & 32 when 32 then @c22 else [TolDays] end,
		[VATFirst] = case substring(@bitmap,3,1) & 64 when 64 then @c23 else [VATFirst] end,
		[CrdMthd] = case substring(@bitmap,3,1) & 128 when 128 then @c24 else [CrdMthd] end,
		[CshRelev] = case substring(@bitmap,4,1) & 1 when 1 then @c25 else [CshRelev] end,
		[UserSign2] = case substring(@bitmap,4,1) & 2 when 2 then @c26 else [UserSign2] end,
		[UpdateDate] = case substring(@bitmap,4,1) & 4 when 4 then @c27 else [UpdateDate] end,
		[LogInstanc] = case substring(@bitmap,4,1) & 8 when 8 then @c28 else [LogInstanc] end,
		[CreateDate] = case substring(@bitmap,4,1) & 16 when 16 then @c29 else [CreateDate] end,
		[PDueMonEnd] = case substring(@bitmap,4,1) & 32 when 32 then @c30 else [PDueMonEnd] end,
		[Active] = case substring(@bitmap,4,1) & 64 when 64 then @c31 else [Active] end
	where [GroupNum] = @pkc1
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[GroupNum] = ' + convert(nvarchar(100),@pkc1,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[US].[OCTG]', @param2=@primarykey_text, @param3=13233 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end 
end

GO

