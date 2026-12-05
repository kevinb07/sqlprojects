create procedure [sp_MSupd_USITR1]
		@c1 int = NULL,
		@c2 int = NULL,
		@c3 nvarchar(15) = NULL,
		@c4 int = NULL,
		@c5 int = NULL,
		@c6 nvarchar(20) = NULL,
		@c7 int = NULL,
		@c8 numeric(19,6) = NULL,
		@c9 numeric(19,6) = NULL,
		@c10 numeric(19,6) = NULL,
		@c11 nvarchar(3) = NULL,
		@c12 numeric(19,6) = NULL,
		@c13 char(1) = NULL,
		@c14 nvarchar(15) = NULL,
		@c15 numeric(19,6) = NULL,
		@c16 numeric(19,6) = NULL,
		@c17 numeric(19,6) = NULL,
		@c18 numeric(19,6) = NULL,
		@c19 numeric(19,6) = NULL,
		@c20 numeric(19,6) = NULL,
		@c21 numeric(19,6) = NULL,
		@c22 numeric(19,6) = NULL,
		@c23 int = NULL,
		@c24 nvarchar(20) = NULL,
		@c25 int = NULL,
		@c26 char(1) = NULL,
		@pkc1 int = NULL,
		@pkc2 int = NULL,
		@bitmap binary(4)
as
begin  
	declare @primarykey_text nvarchar(100) = ''
if (substring(@bitmap,1,1) & 1 = 1) or
 (substring(@bitmap,1,1) & 2 = 2)
begin 

update [US].[ITR1] set
		[ReconNum] = case substring(@bitmap,1,1) & 1 when 1 then @c1 else [ReconNum] end,
		[LineSeq] = case substring(@bitmap,1,1) & 2 when 2 then @c2 else [LineSeq] end,
		[ShortName] = case substring(@bitmap,1,1) & 4 when 4 then @c3 else [ShortName] end,
		[TransId] = case substring(@bitmap,1,1) & 8 when 8 then @c4 else [TransId] end,
		[TransRowId] = case substring(@bitmap,1,1) & 16 when 16 then @c5 else [TransRowId] end,
		[SrcObjTyp] = case substring(@bitmap,1,1) & 32 when 32 then @c6 else [SrcObjTyp] end,
		[SrcObjAbs] = case substring(@bitmap,1,1) & 64 when 64 then @c7 else [SrcObjAbs] end,
		[ReconSum] = case substring(@bitmap,1,1) & 128 when 128 then @c8 else [ReconSum] end,
		[ReconSumFC] = case substring(@bitmap,2,1) & 1 when 1 then @c9 else [ReconSumFC] end,
		[ReconSumSC] = case substring(@bitmap,2,1) & 2 when 2 then @c10 else [ReconSumSC] end,
		[FrgnCurr] = case substring(@bitmap,2,1) & 4 when 4 then @c11 else [FrgnCurr] end,
		[SumMthCurr] = case substring(@bitmap,2,1) & 8 when 8 then @c12 else [SumMthCurr] end,
		[IsCredit] = case substring(@bitmap,2,1) & 16 when 16 then @c13 else [IsCredit] end,
		[Account] = case substring(@bitmap,2,1) & 32 when 32 then @c14 else [Account] end,
		[CashDisSum] = case substring(@bitmap,2,1) & 64 when 64 then @c15 else [CashDisSum] end,
		[WTSum] = case substring(@bitmap,2,1) & 128 when 128 then @c16 else [WTSum] end,
		[WTSumFC] = case substring(@bitmap,3,1) & 1 when 1 then @c17 else [WTSumFC] end,
		[WTSumSC] = case substring(@bitmap,3,1) & 2 when 2 then @c18 else [WTSumSC] end,
		[ExpSum] = case substring(@bitmap,3,1) & 4 when 4 then @c19 else [ExpSum] end,
		[ExpSumFC] = case substring(@bitmap,3,1) & 8 when 8 then @c20 else [ExpSumFC] end,
		[ExpSumSC] = case substring(@bitmap,3,1) & 16 when 16 then @c21 else [ExpSumSC] end,
		[netBefDisc] = case substring(@bitmap,3,1) & 32 when 32 then @c22 else [netBefDisc] end,
		[MIEntry] = case substring(@bitmap,3,1) & 64 when 64 then @c23 else [MIEntry] end,
		[MIType] = case substring(@bitmap,3,1) & 128 when 128 then @c24 else [MIType] end,
		[InstID] = case substring(@bitmap,4,1) & 1 when 1 then @c25 else [InstID] end,
		[IntrsStat] = case substring(@bitmap,4,1) & 2 when 2 then @c26 else [IntrsStat] end
	where [ReconNum] = @pkc1
  and [LineSeq] = @pkc2
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[ReconNum] = ' + convert(nvarchar(100),@pkc1,1) + ', '
				set @primarykey_text = @primarykey_text + '[LineSeq] = ' + convert(nvarchar(100),@pkc2,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[US].[ITR1]', @param2=@primarykey_text, @param3=13233 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end  
else
begin 

update [US].[ITR1] set
		[ShortName] = case substring(@bitmap,1,1) & 4 when 4 then @c3 else [ShortName] end,
		[TransId] = case substring(@bitmap,1,1) & 8 when 8 then @c4 else [TransId] end,
		[TransRowId] = case substring(@bitmap,1,1) & 16 when 16 then @c5 else [TransRowId] end,
		[SrcObjTyp] = case substring(@bitmap,1,1) & 32 when 32 then @c6 else [SrcObjTyp] end,
		[SrcObjAbs] = case substring(@bitmap,1,1) & 64 when 64 then @c7 else [SrcObjAbs] end,
		[ReconSum] = case substring(@bitmap,1,1) & 128 when 128 then @c8 else [ReconSum] end,
		[ReconSumFC] = case substring(@bitmap,2,1) & 1 when 1 then @c9 else [ReconSumFC] end,
		[ReconSumSC] = case substring(@bitmap,2,1) & 2 when 2 then @c10 else [ReconSumSC] end,
		[FrgnCurr] = case substring(@bitmap,2,1) & 4 when 4 then @c11 else [FrgnCurr] end,
		[SumMthCurr] = case substring(@bitmap,2,1) & 8 when 8 then @c12 else [SumMthCurr] end,
		[IsCredit] = case substring(@bitmap,2,1) & 16 when 16 then @c13 else [IsCredit] end,
		[Account] = case substring(@bitmap,2,1) & 32 when 32 then @c14 else [Account] end,
		[CashDisSum] = case substring(@bitmap,2,1) & 64 when 64 then @c15 else [CashDisSum] end,
		[WTSum] = case substring(@bitmap,2,1) & 128 when 128 then @c16 else [WTSum] end,
		[WTSumFC] = case substring(@bitmap,3,1) & 1 when 1 then @c17 else [WTSumFC] end,
		[WTSumSC] = case substring(@bitmap,3,1) & 2 when 2 then @c18 else [WTSumSC] end,
		[ExpSum] = case substring(@bitmap,3,1) & 4 when 4 then @c19 else [ExpSum] end,
		[ExpSumFC] = case substring(@bitmap,3,1) & 8 when 8 then @c20 else [ExpSumFC] end,
		[ExpSumSC] = case substring(@bitmap,3,1) & 16 when 16 then @c21 else [ExpSumSC] end,
		[netBefDisc] = case substring(@bitmap,3,1) & 32 when 32 then @c22 else [netBefDisc] end,
		[MIEntry] = case substring(@bitmap,3,1) & 64 when 64 then @c23 else [MIEntry] end,
		[MIType] = case substring(@bitmap,3,1) & 128 when 128 then @c24 else [MIType] end,
		[InstID] = case substring(@bitmap,4,1) & 1 when 1 then @c25 else [InstID] end,
		[IntrsStat] = case substring(@bitmap,4,1) & 2 when 2 then @c26 else [IntrsStat] end
	where [ReconNum] = @pkc1
  and [LineSeq] = @pkc2
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[ReconNum] = ' + convert(nvarchar(100),@pkc1,1) + ', '
				set @primarykey_text = @primarykey_text + '[LineSeq] = ' + convert(nvarchar(100),@pkc2,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[US].[ITR1]', @param2=@primarykey_text, @param3=13233 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end 
end

GO

