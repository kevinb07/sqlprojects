create procedure [sp_MSupd_USOCDC]
		@c1 nvarchar(20) = NULL,
		@c2 nvarchar(100) = NULL,
		@c3 char(1) = NULL,
		@c4 char(1) = NULL,
		@c5 char(1) = NULL,
		@c6 char(1) = NULL,
		@c7 char(1) = NULL,
		@pkc1 nvarchar(20) = NULL,
		@bitmap binary(1)
as
begin  
	declare @primarykey_text nvarchar(100) = ''
if (substring(@bitmap,1,1) & 1 = 1)
begin 

update [US].[OCDC] set
		[Code] = case substring(@bitmap,1,1) & 1 when 1 then @c1 else [Code] end,
		[TableDesc] = case substring(@bitmap,1,1) & 2 when 2 then @c2 else [TableDesc] end,
		[ByDate] = case substring(@bitmap,1,1) & 4 when 4 then @c3 else [ByDate] end,
		[Freight] = case substring(@bitmap,1,1) & 8 when 8 then @c4 else [Freight] end,
		[Tax] = case substring(@bitmap,1,1) & 16 when 16 then @c5 else [Tax] end,
		[VatCrctn] = case substring(@bitmap,1,1) & 32 when 32 then @c6 else [VatCrctn] end,
		[BaseDate] = case substring(@bitmap,1,1) & 64 when 64 then @c7 else [BaseDate] end
	where [Code] = @pkc1
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[Code] = ' + convert(nvarchar(100),@pkc1,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[US].[OCDC]', @param2=@primarykey_text, @param3=13233 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end  
else
begin 

update [US].[OCDC] set
		[TableDesc] = case substring(@bitmap,1,1) & 2 when 2 then @c2 else [TableDesc] end,
		[ByDate] = case substring(@bitmap,1,1) & 4 when 4 then @c3 else [ByDate] end,
		[Freight] = case substring(@bitmap,1,1) & 8 when 8 then @c4 else [Freight] end,
		[Tax] = case substring(@bitmap,1,1) & 16 when 16 then @c5 else [Tax] end,
		[VatCrctn] = case substring(@bitmap,1,1) & 32 when 32 then @c6 else [VatCrctn] end,
		[BaseDate] = case substring(@bitmap,1,1) & 64 when 64 then @c7 else [BaseDate] end
	where [Code] = @pkc1
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[Code] = ' + convert(nvarchar(100),@pkc1,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[US].[OCDC]', @param2=@primarykey_text, @param3=13233 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end 
end

GO

