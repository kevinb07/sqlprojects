create procedure [sp_MSupd_USOITR]
		@c1 int = NULL,
		@c2 char(1) = NULL,
		@c3 nvarchar(2) = NULL,
		@c4 datetime = NULL,
		@c5 numeric(19,6) = NULL,
		@c6 nvarchar(3) = NULL,
		@c7 char(1) = NULL,
		@c8 int = NULL,
		@c9 char(1) = NULL,
		@c10 nvarchar(20) = NULL,
		@c11 int = NULL,
		@c12 datetime = NULL,
		@c13 smallint = NULL,
		@c14 char(1) = NULL,
		@c15 smallint = NULL,
		@c16 nvarchar(2) = NULL,
		@c17 nvarchar(2) = NULL,
		@c18 nvarchar(2) = NULL,
		@c19 char(1) = NULL,
		@c20 nvarchar(13) = NULL,
		@c21 int = NULL,
		@c22 int = NULL,
		@c23 nvarchar(50) = NULL,
		@c24 int = NULL,
		@c25 nvarchar(200) = NULL,
		@c26 nvarchar(32) = NULL,
		@c27 char(1) = NULL,
		@c28 int = NULL,
		@c29 int = NULL,
		@c30 nvarchar(20) = NULL,
		@pkc1 int = NULL,
		@bitmap binary(4)
as
begin  
	declare @primarykey_text nvarchar(100) = ''
if (substring(@bitmap,1,1) & 1 = 1)
begin 

update [US].[OITR] set
		[ReconNum] = case substring(@bitmap,1,1) & 1 when 1 then @c1 else [ReconNum] end,
		[IsCard] = case substring(@bitmap,1,1) & 2 when 2 then @c2 else [IsCard] end,
		[ReconType] = case substring(@bitmap,1,1) & 4 when 4 then @c3 else [ReconType] end,
		[ReconDate] = case substring(@bitmap,1,1) & 8 when 8 then @c4 else [ReconDate] end,
		[Total] = case substring(@bitmap,1,1) & 16 when 16 then @c5 else [Total] end,
		[ReconCurr] = case substring(@bitmap,1,1) & 32 when 32 then @c6 else [ReconCurr] end,
		[Canceled] = case substring(@bitmap,1,1) & 64 when 64 then @c7 else [Canceled] end,
		[CancelAbs] = case substring(@bitmap,1,1) & 128 when 128 then @c8 else [CancelAbs] end,
		[IsSystem] = case substring(@bitmap,2,1) & 1 when 1 then @c9 else [IsSystem] end,
		[InitObjTyp] = case substring(@bitmap,2,1) & 2 when 2 then @c10 else [InitObjTyp] end,
		[InitObjAbs] = case substring(@bitmap,2,1) & 4 when 4 then @c11 else [InitObjAbs] end,
		[CreateDate] = case substring(@bitmap,2,1) & 8 when 8 then @c12 else [CreateDate] end,
		[CreateTime] = case substring(@bitmap,2,1) & 16 when 16 then @c13 else [CreateTime] end,
		[DataSource] = case substring(@bitmap,2,1) & 32 when 32 then @c14 else [DataSource] end,
		[UserSign] = case substring(@bitmap,2,1) & 64 when 64 then @c15 else [UserSign] end,
		[ReconRule1] = case substring(@bitmap,2,1) & 128 when 128 then @c16 else [ReconRule1] end,
		[ReconRule2] = case substring(@bitmap,3,1) & 1 when 1 then @c17 else [ReconRule2] end,
		[ReconRule3] = case substring(@bitmap,3,1) & 2 when 2 then @c18 else [ReconRule3] end,
		[IsMultiBP] = case substring(@bitmap,3,1) & 4 when 4 then @c19 else [IsMultiBP] end,
		[VersionNum] = case substring(@bitmap,3,1) & 8 when 8 then @c20 else [VersionNum] end,
		[OldMatNum] = case substring(@bitmap,3,1) & 16 when 16 then @c21 else [OldMatNum] end,
		[ReconJEId] = case substring(@bitmap,3,1) & 32 when 32 then @c22 else [ReconJEId] end,
		[BuildDesc] = case substring(@bitmap,3,1) & 64 when 64 then @c23 else [BuildDesc] end,
		[BPLId] = case substring(@bitmap,3,1) & 128 when 128 then @c24 else [BPLId] end,
		[BPLName] = case substring(@bitmap,4,1) & 1 when 1 then @c25 else [BPLName] end,
		[VATRegNum] = case substring(@bitmap,4,1) & 2 when 2 then @c26 else [VATRegNum] end,
		[IsElectr] = case substring(@bitmap,4,1) & 4 when 4 then @c27 else [IsElectr] end,
		[CreateTS] = case substring(@bitmap,4,1) & 8 when 8 then @c28 else [CreateTS] end,
		[UpdateTS] = case substring(@bitmap,4,1) & 16 when 16 then @c29 else [UpdateTS] end,
		[ObjType] = case substring(@bitmap,4,1) & 32 when 32 then @c30 else [ObjType] end
	where [ReconNum] = @pkc1
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[ReconNum] = ' + convert(nvarchar(100),@pkc1,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[US].[OITR]', @param2=@primarykey_text, @param3=13233 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end  
else
begin 

update [US].[OITR] set
		[IsCard] = case substring(@bitmap,1,1) & 2 when 2 then @c2 else [IsCard] end,
		[ReconType] = case substring(@bitmap,1,1) & 4 when 4 then @c3 else [ReconType] end,
		[ReconDate] = case substring(@bitmap,1,1) & 8 when 8 then @c4 else [ReconDate] end,
		[Total] = case substring(@bitmap,1,1) & 16 when 16 then @c5 else [Total] end,
		[ReconCurr] = case substring(@bitmap,1,1) & 32 when 32 then @c6 else [ReconCurr] end,
		[Canceled] = case substring(@bitmap,1,1) & 64 when 64 then @c7 else [Canceled] end,
		[CancelAbs] = case substring(@bitmap,1,1) & 128 when 128 then @c8 else [CancelAbs] end,
		[IsSystem] = case substring(@bitmap,2,1) & 1 when 1 then @c9 else [IsSystem] end,
		[InitObjTyp] = case substring(@bitmap,2,1) & 2 when 2 then @c10 else [InitObjTyp] end,
		[InitObjAbs] = case substring(@bitmap,2,1) & 4 when 4 then @c11 else [InitObjAbs] end,
		[CreateDate] = case substring(@bitmap,2,1) & 8 when 8 then @c12 else [CreateDate] end,
		[CreateTime] = case substring(@bitmap,2,1) & 16 when 16 then @c13 else [CreateTime] end,
		[DataSource] = case substring(@bitmap,2,1) & 32 when 32 then @c14 else [DataSource] end,
		[UserSign] = case substring(@bitmap,2,1) & 64 when 64 then @c15 else [UserSign] end,
		[ReconRule1] = case substring(@bitmap,2,1) & 128 when 128 then @c16 else [ReconRule1] end,
		[ReconRule2] = case substring(@bitmap,3,1) & 1 when 1 then @c17 else [ReconRule2] end,
		[ReconRule3] = case substring(@bitmap,3,1) & 2 when 2 then @c18 else [ReconRule3] end,
		[IsMultiBP] = case substring(@bitmap,3,1) & 4 when 4 then @c19 else [IsMultiBP] end,
		[VersionNum] = case substring(@bitmap,3,1) & 8 when 8 then @c20 else [VersionNum] end,
		[OldMatNum] = case substring(@bitmap,3,1) & 16 when 16 then @c21 else [OldMatNum] end,
		[ReconJEId] = case substring(@bitmap,3,1) & 32 when 32 then @c22 else [ReconJEId] end,
		[BuildDesc] = case substring(@bitmap,3,1) & 64 when 64 then @c23 else [BuildDesc] end,
		[BPLId] = case substring(@bitmap,3,1) & 128 when 128 then @c24 else [BPLId] end,
		[BPLName] = case substring(@bitmap,4,1) & 1 when 1 then @c25 else [BPLName] end,
		[VATRegNum] = case substring(@bitmap,4,1) & 2 when 2 then @c26 else [VATRegNum] end,
		[IsElectr] = case substring(@bitmap,4,1) & 4 when 4 then @c27 else [IsElectr] end,
		[CreateTS] = case substring(@bitmap,4,1) & 8 when 8 then @c28 else [CreateTS] end,
		[UpdateTS] = case substring(@bitmap,4,1) & 16 when 16 then @c29 else [UpdateTS] end,
		[ObjType] = case substring(@bitmap,4,1) & 32 when 32 then @c30 else [ObjType] end
	where [ReconNum] = @pkc1
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[ReconNum] = ' + convert(nvarchar(100),@pkc1,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[US].[OITR]', @param2=@primarykey_text, @param3=13233 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end 
end

GO

