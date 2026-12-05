create procedure [sp_MSupd_USOFPR]
		@c1 int = NULL,
		@c2 nvarchar(20) = NULL,
		@c3 nvarchar(20) = NULL,
		@c4 datetime = NULL,
		@c5 datetime = NULL,
		@c6 datetime = NULL,
		@c7 datetime = NULL,
		@c8 datetime = NULL,
		@c9 datetime = NULL,
		@c10 char(1) = NULL,
		@c11 char(1) = NULL,
		@c12 char(1) = NULL,
		@c13 smallint = NULL,
		@c14 int = NULL,
		@c15 char(1) = NULL,
		@c16 char(1) = NULL,
		@c17 char(1) = NULL,
		@c18 int = NULL,
		@c19 nvarchar(10) = NULL,
		@c20 nvarchar(10) = NULL,
		@c21 int = NULL,
		@c22 datetime = NULL,
		@c23 char(1) = NULL,
		@c24 char(1) = NULL,
		@c25 smallint = NULL,
		@pkc1 int = NULL,
		@bitmap binary(4)
as
begin  
	declare @primarykey_text nvarchar(100) = ''
if (substring(@bitmap,1,1) & 1 = 1)
begin 

update [US].[OFPR] set
		[AbsEntry] = case substring(@bitmap,1,1) & 1 when 1 then @c1 else [AbsEntry] end,
		[Code] = case substring(@bitmap,1,1) & 2 when 2 then @c2 else [Code] end,
		[Name] = case substring(@bitmap,1,1) & 4 when 4 then @c3 else [Name] end,
		[F_RefDate] = case substring(@bitmap,1,1) & 8 when 8 then @c4 else [F_RefDate] end,
		[T_RefDate] = case substring(@bitmap,1,1) & 16 when 16 then @c5 else [T_RefDate] end,
		[F_DueDate] = case substring(@bitmap,1,1) & 32 when 32 then @c6 else [F_DueDate] end,
		[T_DueDate] = case substring(@bitmap,1,1) & 64 when 64 then @c7 else [T_DueDate] end,
		[F_TaxDate] = case substring(@bitmap,1,1) & 128 when 128 then @c8 else [F_TaxDate] end,
		[T_TaxDate] = case substring(@bitmap,2,1) & 1 when 1 then @c9 else [T_TaxDate] end,
		[Free2] = case substring(@bitmap,2,1) & 2 when 2 then @c10 else [Free2] end,
		[Free3] = case substring(@bitmap,2,1) & 4 when 4 then @c11 else [Free3] end,
		[DataSource] = case substring(@bitmap,2,1) & 8 when 8 then @c12 else [DataSource] end,
		[UserSign] = case substring(@bitmap,2,1) & 16 when 16 then @c13 else [UserSign] end,
		[SubNum] = case substring(@bitmap,2,1) & 32 when 32 then @c14 else [SubNum] end,
		[Free] = case substring(@bitmap,2,1) & 64 when 64 then @c15 else [Free] end,
		[Free1] = case substring(@bitmap,2,1) & 128 when 128 then @c16 else [Free1] end,
		[Addition] = case substring(@bitmap,3,1) & 1 when 1 then @c17 else [Addition] end,
		[AddNum] = case substring(@bitmap,3,1) & 2 when 2 then @c18 else [AddNum] end,
		[Category] = case substring(@bitmap,3,1) & 4 when 4 then @c19 else [Category] end,
		[Indicator] = case substring(@bitmap,3,1) & 8 when 8 then @c20 else [Indicator] end,
		[LogInstanc] = case substring(@bitmap,3,1) & 16 when 16 then @c21 else [LogInstanc] end,
		[UpdateDate] = case substring(@bitmap,3,1) & 32 when 32 then @c22 else [UpdateDate] end,
		[WasStatChd] = case substring(@bitmap,3,1) & 64 when 64 then @c23 else [WasStatChd] end,
		[PeriodStat] = case substring(@bitmap,3,1) & 128 when 128 then @c24 else [PeriodStat] end,
		[UserSign2] = case substring(@bitmap,4,1) & 1 when 1 then @c25 else [UserSign2] end
	where [AbsEntry] = @pkc1
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[AbsEntry] = ' + convert(nvarchar(100),@pkc1,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[US].[OFPR]', @param2=@primarykey_text, @param3=13233 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end  
else
begin 

update [US].[OFPR] set
		[Code] = case substring(@bitmap,1,1) & 2 when 2 then @c2 else [Code] end,
		[Name] = case substring(@bitmap,1,1) & 4 when 4 then @c3 else [Name] end,
		[F_RefDate] = case substring(@bitmap,1,1) & 8 when 8 then @c4 else [F_RefDate] end,
		[T_RefDate] = case substring(@bitmap,1,1) & 16 when 16 then @c5 else [T_RefDate] end,
		[F_DueDate] = case substring(@bitmap,1,1) & 32 when 32 then @c6 else [F_DueDate] end,
		[T_DueDate] = case substring(@bitmap,1,1) & 64 when 64 then @c7 else [T_DueDate] end,
		[F_TaxDate] = case substring(@bitmap,1,1) & 128 when 128 then @c8 else [F_TaxDate] end,
		[T_TaxDate] = case substring(@bitmap,2,1) & 1 when 1 then @c9 else [T_TaxDate] end,
		[Free2] = case substring(@bitmap,2,1) & 2 when 2 then @c10 else [Free2] end,
		[Free3] = case substring(@bitmap,2,1) & 4 when 4 then @c11 else [Free3] end,
		[DataSource] = case substring(@bitmap,2,1) & 8 when 8 then @c12 else [DataSource] end,
		[UserSign] = case substring(@bitmap,2,1) & 16 when 16 then @c13 else [UserSign] end,
		[SubNum] = case substring(@bitmap,2,1) & 32 when 32 then @c14 else [SubNum] end,
		[Free] = case substring(@bitmap,2,1) & 64 when 64 then @c15 else [Free] end,
		[Free1] = case substring(@bitmap,2,1) & 128 when 128 then @c16 else [Free1] end,
		[Addition] = case substring(@bitmap,3,1) & 1 when 1 then @c17 else [Addition] end,
		[AddNum] = case substring(@bitmap,3,1) & 2 when 2 then @c18 else [AddNum] end,
		[Category] = case substring(@bitmap,3,1) & 4 when 4 then @c19 else [Category] end,
		[Indicator] = case substring(@bitmap,3,1) & 8 when 8 then @c20 else [Indicator] end,
		[LogInstanc] = case substring(@bitmap,3,1) & 16 when 16 then @c21 else [LogInstanc] end,
		[UpdateDate] = case substring(@bitmap,3,1) & 32 when 32 then @c22 else [UpdateDate] end,
		[WasStatChd] = case substring(@bitmap,3,1) & 64 when 64 then @c23 else [WasStatChd] end,
		[PeriodStat] = case substring(@bitmap,3,1) & 128 when 128 then @c24 else [PeriodStat] end,
		[UserSign2] = case substring(@bitmap,4,1) & 1 when 1 then @c25 else [UserSign2] end
	where [AbsEntry] = @pkc1
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[AbsEntry] = ' + convert(nvarchar(100),@pkc1,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[US].[OFPR]', @param2=@primarykey_text, @param3=13233 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end 
end

GO

