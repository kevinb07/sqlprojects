create procedure [sp_MSdel_GBRIN1]
		@pkc1 int,
		@pkc2 int
as
begin  

	declare @primarykey_text nvarchar(100) = ''
	delete [GB].[RIN1] 
	where [DocEntry] = @pkc1
  and [LineNum] = @pkc2
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[DocEntry] = ' + convert(nvarchar(100),@pkc1,1) + ', '
				set @primarykey_text = @primarykey_text + '[LineNum] = ' + convert(nvarchar(100),@pkc2,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[GB].[RIN1]', @param2=@primarykey_text, @param3=13234 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end

GO

