create procedure [sp_MSupd_GBOPRC]
		@c1 nvarchar(8) = NULL,
		@c2 nvarchar(30) = NULL,
		@c3 nvarchar(4) = NULL,
		@c4 numeric(19,6) = NULL,
		@c5 char(1) = NULL,
		@c6 char(1) = NULL,
		@c7 smallint = NULL,
		@c8 smallint = NULL,
		@c9 nvarchar(8) = NULL,
		@c10 datetime = NULL,
		@c11 datetime = NULL,
		@c12 char(1) = NULL,
		@c13 int = NULL,
		@c14 smallint = NULL,
		@c15 datetime = NULL,
		@c16 int = NULL,
		@pkc1 nvarchar(8) = NULL,
		@bitmap binary(2)
as
begin  
	declare @primarykey_text nvarchar(100) = ''
if (substring(@bitmap,1,1) & 1 = 1)
begin 

update [GB].[OPRC] set
		[PrcCode] = case substring(@bitmap,1,1) & 1 when 1 then @c1 else [PrcCode] end,
		[PrcName] = case substring(@bitmap,1,1) & 2 when 2 then @c2 else [PrcName] end,
		[GrpCode] = case substring(@bitmap,1,1) & 4 when 4 then @c3 else [GrpCode] end,
		[Balance] = case substring(@bitmap,1,1) & 8 when 8 then @c4 else [Balance] end,
		[Locked] = case substring(@bitmap,1,1) & 16 when 16 then @c5 else [Locked] end,
		[DataSource] = case substring(@bitmap,1,1) & 32 when 32 then @c6 else [DataSource] end,
		[UserSign] = case substring(@bitmap,1,1) & 64 when 64 then @c7 else [UserSign] end,
		[DimCode] = case substring(@bitmap,1,1) & 128 when 128 then @c8 else [DimCode] end,
		[CCTypeCode] = case substring(@bitmap,2,1) & 1 when 1 then @c9 else [CCTypeCode] end,
		[ValidFrom] = case substring(@bitmap,2,1) & 2 when 2 then @c10 else [ValidFrom] end,
		[ValidTo] = case substring(@bitmap,2,1) & 4 when 4 then @c11 else [ValidTo] end,
		[Active] = case substring(@bitmap,2,1) & 8 when 8 then @c12 else [Active] end,
		[LogInstanc] = case substring(@bitmap,2,1) & 16 when 16 then @c13 else [LogInstanc] end,
		[UserSign2] = case substring(@bitmap,2,1) & 32 when 32 then @c14 else [UserSign2] end,
		[UpdateDate] = case substring(@bitmap,2,1) & 64 when 64 then @c15 else [UpdateDate] end,
		[CCOwner] = case substring(@bitmap,2,1) & 128 when 128 then @c16 else [CCOwner] end
	where [PrcCode] = @pkc1
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[PrcCode] = ' + convert(nvarchar(100),@pkc1,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[GB].[OPRC]', @param2=@primarykey_text, @param3=13233 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end  
else
begin 

update [GB].[OPRC] set
		[PrcName] = case substring(@bitmap,1,1) & 2 when 2 then @c2 else [PrcName] end,
		[GrpCode] = case substring(@bitmap,1,1) & 4 when 4 then @c3 else [GrpCode] end,
		[Balance] = case substring(@bitmap,1,1) & 8 when 8 then @c4 else [Balance] end,
		[Locked] = case substring(@bitmap,1,1) & 16 when 16 then @c5 else [Locked] end,
		[DataSource] = case substring(@bitmap,1,1) & 32 when 32 then @c6 else [DataSource] end,
		[UserSign] = case substring(@bitmap,1,1) & 64 when 64 then @c7 else [UserSign] end,
		[DimCode] = case substring(@bitmap,1,1) & 128 when 128 then @c8 else [DimCode] end,
		[CCTypeCode] = case substring(@bitmap,2,1) & 1 when 1 then @c9 else [CCTypeCode] end,
		[ValidFrom] = case substring(@bitmap,2,1) & 2 when 2 then @c10 else [ValidFrom] end,
		[ValidTo] = case substring(@bitmap,2,1) & 4 when 4 then @c11 else [ValidTo] end,
		[Active] = case substring(@bitmap,2,1) & 8 when 8 then @c12 else [Active] end,
		[LogInstanc] = case substring(@bitmap,2,1) & 16 when 16 then @c13 else [LogInstanc] end,
		[UserSign2] = case substring(@bitmap,2,1) & 32 when 32 then @c14 else [UserSign2] end,
		[UpdateDate] = case substring(@bitmap,2,1) & 64 when 64 then @c15 else [UpdateDate] end,
		[CCOwner] = case substring(@bitmap,2,1) & 128 when 128 then @c16 else [CCOwner] end
	where [PrcCode] = @pkc1
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[PrcCode] = ' + convert(nvarchar(100),@pkc1,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[GB].[OPRC]', @param2=@primarykey_text, @param3=13233 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end 
end

GO

