create procedure [sp_MSdel_USCRD1]
		@pkc2 nvarchar(50),
		@pkc1 nvarchar(15),
		@pkc3 char(1)
as
begin  
if @pkc3 is null
     set @pkc3 = ('S')
	declare @primarykey_text nvarchar(100) = ''
	delete [US].[CRD1] 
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
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[US].[CRD1]', @param2=@primarykey_text, @param3=13234 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end

GO

