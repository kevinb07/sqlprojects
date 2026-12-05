create procedure [sp_MSdel_USUFD1]
		@pkc1 nvarchar(21),
		@pkc2 smallint,
		@pkc3 smallint
as
begin  

	declare @primarykey_text nvarchar(100) = ''
	delete [US].[UFD1] 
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
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[US].[UFD1]', @param2=@primarykey_text, @param3=13234 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end

GO

