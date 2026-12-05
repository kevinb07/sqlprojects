create procedure [sp_MSupd_USOUSR]
		@c1 smallint = NULL,
		@c2 nvarchar(25) = NULL,
		@c3 nvarchar(155) = NULL,
		@c4 char(1) = NULL,
		@c5 numeric(19,6) = NULL,
		@c6 nvarchar(100) = NULL,
		@c7 smallint = NULL,
		@c8 datetime = NULL,
		@c9 smallint = NULL,
		@c10 datetime = NULL,
		@pkc1 smallint = NULL,
		@bitmap binary(2)
as
begin  
	declare @primarykey_text nvarchar(100) = ''
if (substring(@bitmap,1,1) & 1 = 1)
begin 

update [US].[OUSR] set
		[USERID] = case substring(@bitmap,1,1) & 1 when 1 then @c1 else [USERID] end,
		[USER_CODE] = case substring(@bitmap,1,1) & 2 when 2 then @c2 else [USER_CODE] end,
		[U_NAME] = case substring(@bitmap,1,1) & 4 when 4 then @c3 else [U_NAME] end,
		[SUPERUSER] = case substring(@bitmap,1,1) & 8 when 8 then @c4 else [SUPERUSER] end,
		[DISCOUNT] = case substring(@bitmap,1,1) & 16 when 16 then @c5 else [DISCOUNT] end,
		[E_Mail] = case substring(@bitmap,1,1) & 32 when 32 then @c6 else [E_Mail] end,
		[userSign] = case substring(@bitmap,1,1) & 64 when 64 then @c7 else [userSign] end,
		[createDate] = case substring(@bitmap,1,1) & 128 when 128 then @c8 else [createDate] end,
		[userSign2] = case substring(@bitmap,2,1) & 1 when 1 then @c9 else [userSign2] end,
		[updateDate] = case substring(@bitmap,2,1) & 2 when 2 then @c10 else [updateDate] end
	where [USERID] = @pkc1
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[USERID] = ' + convert(nvarchar(100),@pkc1,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[US].[OUSR]', @param2=@primarykey_text, @param3=13233 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end  
else
begin 

update [US].[OUSR] set
		[USER_CODE] = case substring(@bitmap,1,1) & 2 when 2 then @c2 else [USER_CODE] end,
		[U_NAME] = case substring(@bitmap,1,1) & 4 when 4 then @c3 else [U_NAME] end,
		[SUPERUSER] = case substring(@bitmap,1,1) & 8 when 8 then @c4 else [SUPERUSER] end,
		[DISCOUNT] = case substring(@bitmap,1,1) & 16 when 16 then @c5 else [DISCOUNT] end,
		[E_Mail] = case substring(@bitmap,1,1) & 32 when 32 then @c6 else [E_Mail] end,
		[userSign] = case substring(@bitmap,1,1) & 64 when 64 then @c7 else [userSign] end,
		[createDate] = case substring(@bitmap,1,1) & 128 when 128 then @c8 else [createDate] end,
		[userSign2] = case substring(@bitmap,2,1) & 1 when 1 then @c9 else [userSign2] end,
		[updateDate] = case substring(@bitmap,2,1) & 2 when 2 then @c10 else [updateDate] end
	where [USERID] = @pkc1
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[USERID] = ' + convert(nvarchar(100),@pkc1,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[US].[OUSR]', @param2=@primarykey_text, @param3=13233 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end 
end

GO

