create procedure [sp_MSupd_USOCRG]
		@c1 smallint = NULL,
		@c2 nvarchar(100) = NULL,
		@c3 char(1) = NULL,
		@c4 char(1) = NULL,
		@c5 char(1) = NULL,
		@c6 smallint = NULL,
		@c7 smallint = NULL,
		@c8 char(1) = NULL,
		@c9 char(1) = NULL,
		@pkc1 smallint = NULL,
		@bitmap binary(2)
as
begin  
	declare @primarykey_text nvarchar(100) = ''
if (substring(@bitmap,1,1) & 1 = 1)
begin 

update [US].[OCRG] set
		[GroupCode] = case substring(@bitmap,1,1) & 1 when 1 then @c1 else [GroupCode] end,
		[GroupName] = case substring(@bitmap,1,1) & 2 when 2 then @c2 else [GroupName] end,
		[GroupType] = case substring(@bitmap,1,1) & 4 when 4 then @c3 else [GroupType] end,
		[Locked] = case substring(@bitmap,1,1) & 8 when 8 then @c4 else [Locked] end,
		[DataSource] = case substring(@bitmap,1,1) & 16 when 16 then @c5 else [DataSource] end,
		[UserSign] = case substring(@bitmap,1,1) & 32 when 32 then @c6 else [UserSign] end,
		[PriceList] = case substring(@bitmap,1,1) & 64 when 64 then @c7 else [PriceList] end,
		[DiscRel] = case substring(@bitmap,1,1) & 128 when 128 then @c8 else [DiscRel] end,
		[EffecPrice] = case substring(@bitmap,2,1) & 1 when 1 then @c9 else [EffecPrice] end
	where [GroupCode] = @pkc1
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[GroupCode] = ' + convert(nvarchar(100),@pkc1,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[US].[OCRG]', @param2=@primarykey_text, @param3=13233 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end  
else
begin 

update [US].[OCRG] set
		[GroupName] = case substring(@bitmap,1,1) & 2 when 2 then @c2 else [GroupName] end,
		[GroupType] = case substring(@bitmap,1,1) & 4 when 4 then @c3 else [GroupType] end,
		[Locked] = case substring(@bitmap,1,1) & 8 when 8 then @c4 else [Locked] end,
		[DataSource] = case substring(@bitmap,1,1) & 16 when 16 then @c5 else [DataSource] end,
		[UserSign] = case substring(@bitmap,1,1) & 32 when 32 then @c6 else [UserSign] end,
		[PriceList] = case substring(@bitmap,1,1) & 64 when 64 then @c7 else [PriceList] end,
		[DiscRel] = case substring(@bitmap,1,1) & 128 when 128 then @c8 else [DiscRel] end,
		[EffecPrice] = case substring(@bitmap,2,1) & 1 when 1 then @c9 else [EffecPrice] end
	where [GroupCode] = @pkc1
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[GroupCode] = ' + convert(nvarchar(100),@pkc1,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[US].[OCRG]', @param2=@primarykey_text, @param3=13233 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end 
end

GO

