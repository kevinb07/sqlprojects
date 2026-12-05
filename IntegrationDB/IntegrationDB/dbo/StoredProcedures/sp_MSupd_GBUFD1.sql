create procedure [sp_MSupd_GBUFD1]
		@c1 nvarchar(21) = NULL,
		@c2 smallint = NULL,
		@c3 smallint = NULL,
		@c4 nvarchar(254) = NULL,
		@c5 nvarchar(254) = NULL,
		@c6 datetime = NULL,
		@pkc1 nvarchar(21) = NULL,
		@pkc2 smallint = NULL,
		@pkc3 smallint = NULL,
		@bitmap binary(1)
as
begin  
	declare @primarykey_text nvarchar(100) = ''
if (substring(@bitmap,1,1) & 1 = 1) or
 (substring(@bitmap,1,1) & 2 = 2) or
 (substring(@bitmap,1,1) & 4 = 4)
begin 

update [GB].[UFD1] set
		[TableID] = case substring(@bitmap,1,1) & 1 when 1 then @c1 else [TableID] end,
		[FieldID] = case substring(@bitmap,1,1) & 2 when 2 then @c2 else [FieldID] end,
		[IndexID] = case substring(@bitmap,1,1) & 4 when 4 then @c3 else [IndexID] end,
		[FldValue] = case substring(@bitmap,1,1) & 8 when 8 then @c4 else [FldValue] end,
		[Descr] = case substring(@bitmap,1,1) & 16 when 16 then @c5 else [Descr] end,
		[FldDate] = case substring(@bitmap,1,1) & 32 when 32 then @c6 else [FldDate] end
	where [TableID] = @pkc1
  and [FieldID] = @pkc2
  and [IndexID] = @pkc3
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[TableID] = ' + convert(nvarchar(100),@pkc1,1) + ', '
				set @primarykey_text = @primarykey_text + '[FieldID] = ' + convert(nvarchar(100),@pkc2,1) + ', '
				set @primarykey_text = @primarykey_text + '[IndexID] = ' + convert(nvarchar(100),@pkc3,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[GB].[UFD1]', @param2=@primarykey_text, @param3=13233 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end  
else
begin 

update [GB].[UFD1] set
		[FldValue] = case substring(@bitmap,1,1) & 8 when 8 then @c4 else [FldValue] end,
		[Descr] = case substring(@bitmap,1,1) & 16 when 16 then @c5 else [Descr] end,
		[FldDate] = case substring(@bitmap,1,1) & 32 when 32 then @c6 else [FldDate] end
	where [TableID] = @pkc1
  and [FieldID] = @pkc2
  and [IndexID] = @pkc3
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[TableID] = ' + convert(nvarchar(100),@pkc1,1) + ', '
				set @primarykey_text = @primarykey_text + '[FieldID] = ' + convert(nvarchar(100),@pkc2,1) + ', '
				set @primarykey_text = @primarykey_text + '[IndexID] = ' + convert(nvarchar(100),@pkc3,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[GB].[UFD1]', @param2=@primarykey_text, @param3=13233 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end 
end

GO

