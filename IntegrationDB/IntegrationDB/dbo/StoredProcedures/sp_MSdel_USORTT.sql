create procedure [sp_MSdel_USORTT]
		@pkc1 datetime,
		@pkc2 nvarchar(3)
as
begin  

	declare @primarykey_text nvarchar(100) = ''
	delete [US].[ORTT] 
	where [RateDate] = @pkc1
  and [Currency] = @pkc2
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[RateDate] = ' + convert(nvarchar(100),@pkc1,21) + ', '
				set @primarykey_text = @primarykey_text + '[Currency] = ' + convert(nvarchar(100),@pkc2,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[US].[ORTT]', @param2=@primarykey_text, @param3=13234 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end

GO

