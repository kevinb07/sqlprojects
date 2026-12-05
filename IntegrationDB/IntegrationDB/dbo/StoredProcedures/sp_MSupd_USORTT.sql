create procedure [sp_MSupd_USORTT]
		@c1 datetime = NULL,
		@c2 nvarchar(3) = NULL,
		@c3 numeric(19,6) = NULL,
		@c4 char(1) = NULL,
		@c5 smallint = NULL,
		@c6 int = NULL,
		@c7 datetime = NULL,
		@c8 int = NULL,
		@pkc1 datetime = NULL,
		@pkc2 nvarchar(3) = NULL,
		@bitmap binary(1)
as
begin  
	declare @primarykey_text nvarchar(100) = ''
if (substring(@bitmap,1,1) & 1 = 1) or
 (substring(@bitmap,1,1) & 2 = 2)
begin 

update [US].[ORTT] set
		[RateDate] = case substring(@bitmap,1,1) & 1 when 1 then @c1 else [RateDate] end,
		[Currency] = case substring(@bitmap,1,1) & 2 when 2 then @c2 else [Currency] end,
		[Rate] = case substring(@bitmap,1,1) & 4 when 4 then @c3 else [Rate] end,
		[DataSource] = case substring(@bitmap,1,1) & 8 when 8 then @c4 else [DataSource] end,
		[UserSign] = case substring(@bitmap,1,1) & 16 when 16 then @c5 else [UserSign] end,
		[LogInstanc] = case substring(@bitmap,1,1) & 32 when 32 then @c6 else [LogInstanc] end,
		[UpdateDate] = case substring(@bitmap,1,1) & 64 when 64 then @c7 else [UpdateDate] end,
		[UserSign2] = case substring(@bitmap,1,1) & 128 when 128 then @c8 else [UserSign2] end
	where [RateDate] = @pkc1
  and [Currency] = @pkc2
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[RateDate] = ' + convert(nvarchar(100),@pkc1,21) + ', '
				set @primarykey_text = @primarykey_text + '[Currency] = ' + convert(nvarchar(100),@pkc2,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[US].[ORTT]', @param2=@primarykey_text, @param3=13233 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end  
else
begin 

update [US].[ORTT] set
		[Rate] = case substring(@bitmap,1,1) & 4 when 4 then @c3 else [Rate] end,
		[DataSource] = case substring(@bitmap,1,1) & 8 when 8 then @c4 else [DataSource] end,
		[UserSign] = case substring(@bitmap,1,1) & 16 when 16 then @c5 else [UserSign] end,
		[LogInstanc] = case substring(@bitmap,1,1) & 32 when 32 then @c6 else [LogInstanc] end,
		[UpdateDate] = case substring(@bitmap,1,1) & 64 when 64 then @c7 else [UpdateDate] end,
		[UserSign2] = case substring(@bitmap,1,1) & 128 when 128 then @c8 else [UserSign2] end
	where [RateDate] = @pkc1
  and [Currency] = @pkc2
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[RateDate] = ' + convert(nvarchar(100),@pkc1,21) + ', '
				set @primarykey_text = @primarykey_text + '[Currency] = ' + convert(nvarchar(100),@pkc2,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[US].[ORTT]', @param2=@primarykey_text, @param3=13233 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end 
end

GO

