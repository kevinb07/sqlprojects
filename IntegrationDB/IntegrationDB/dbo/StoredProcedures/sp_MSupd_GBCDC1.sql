create procedure [sp_MSupd_GBCDC1]
		@c1 nvarchar(20) = NULL,
		@c2 int = NULL,
		@c3 smallint = NULL,
		@c4 numeric(19,6) = NULL,
		@c5 smallint = NULL,
		@c6 smallint = NULL,
		@pkc1 nvarchar(20) = NULL,
		@pkc2 int = NULL,
		@bitmap binary(1)
as
begin  
	declare @primarykey_text nvarchar(100) = ''
if (substring(@bitmap,1,1) & 1 = 1) or
 (substring(@bitmap,1,1) & 2 = 2)
begin 

update [GB].[CDC1] set
		[CdcCode] = case substring(@bitmap,1,1) & 1 when 1 then @c1 else [CdcCode] end,
		[LineId] = case substring(@bitmap,1,1) & 2 when 2 then @c2 else [LineId] end,
		[NumOfDays] = case substring(@bitmap,1,1) & 4 when 4 then @c3 else [NumOfDays] end,
		[Discount] = case substring(@bitmap,1,1) & 8 when 8 then @c4 else [Discount] end,
		[Day] = case substring(@bitmap,1,1) & 16 when 16 then @c5 else [Day] end,
		[Month] = case substring(@bitmap,1,1) & 32 when 32 then @c6 else [Month] end
	where [CdcCode] = @pkc1
  and [LineId] = @pkc2
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[CdcCode] = ' + convert(nvarchar(100),@pkc1,1) + ', '
				set @primarykey_text = @primarykey_text + '[LineId] = ' + convert(nvarchar(100),@pkc2,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[GB].[CDC1]', @param2=@primarykey_text, @param3=13233 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end  
else
begin 

update [GB].[CDC1] set
		[NumOfDays] = case substring(@bitmap,1,1) & 4 when 4 then @c3 else [NumOfDays] end,
		[Discount] = case substring(@bitmap,1,1) & 8 when 8 then @c4 else [Discount] end,
		[Day] = case substring(@bitmap,1,1) & 16 when 16 then @c5 else [Day] end,
		[Month] = case substring(@bitmap,1,1) & 32 when 32 then @c6 else [Month] end
	where [CdcCode] = @pkc1
  and [LineId] = @pkc2
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[CdcCode] = ' + convert(nvarchar(100),@pkc1,1) + ', '
				set @primarykey_text = @primarykey_text + '[LineId] = ' + convert(nvarchar(100),@pkc2,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[GB].[CDC1]', @param2=@primarykey_text, @param3=13233 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end 
end

GO

