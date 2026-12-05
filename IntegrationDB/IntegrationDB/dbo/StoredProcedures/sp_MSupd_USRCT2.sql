create procedure [sp_MSupd_USRCT2]
		@c1 int = NULL,
		@c2 int = NULL,
		@c3 int = NULL,
		@c4 numeric(19,6) = NULL,
		@c5 numeric(19,6) = NULL,
		@c6 numeric(19,6) = NULL,
		@c7 nvarchar(20) = NULL,
		@c8 numeric(19,6) = NULL,
		@c9 int = NULL,
		@c10 char(1) = NULL,
		@c11 int = NULL,
		@c12 numeric(19,6) = NULL,
		@c13 numeric(19,6) = NULL,
		@c14 numeric(19,6) = NULL,
		@c15 char(1) = NULL,
		@c16 nvarchar(20) = NULL,
		@c17 int = NULL,
		@c18 numeric(19,6) = NULL,
		@c19 numeric(19,6) = NULL,
		@c20 numeric(19,6) = NULL,
		@c21 numeric(19,6) = NULL,
		@c22 numeric(19,6) = NULL,
		@c23 numeric(19,6) = NULL,
		@c24 numeric(19,6) = NULL,
		@c25 numeric(19,6) = NULL,
		@c26 numeric(19,6) = NULL,
		@c27 numeric(19,6) = NULL,
		@c28 numeric(19,6) = NULL,
		@c29 numeric(19,6) = NULL,
		@c30 numeric(19,6) = NULL,
		@c31 numeric(19,6) = NULL,
		@c32 numeric(19,6) = NULL,
		@c33 numeric(19,6) = NULL,
		@c34 numeric(19,6) = NULL,
		@c35 smallint = NULL,
		@c36 numeric(19,6) = NULL,
		@c37 numeric(19,6) = NULL,
		@c38 numeric(19,6) = NULL,
		@c39 datetime = NULL,
		@c40 datetime = NULL,
		@c41 char(1) = NULL,
		@c42 char(1) = NULL,
		@c43 numeric(19,6) = NULL,
		@c44 numeric(19,6) = NULL,
		@c45 numeric(19,6) = NULL,
		@c46 char(1) = NULL,
		@c47 numeric(19,6) = NULL,
		@c48 numeric(19,6) = NULL,
		@c49 numeric(19,6) = NULL,
		@c50 nvarchar(8) = NULL,
		@c51 int = NULL,
		@c52 int = NULL,
		@c53 nvarchar(8) = NULL,
		@c54 nvarchar(8) = NULL,
		@c55 nvarchar(8) = NULL,
		@c56 nvarchar(8) = NULL,
		@c57 char(1) = NULL,
		@c58 numeric(19,6) = NULL,
		@c59 numeric(19,6) = NULL,
		@c60 int = NULL,
		@c61 nvarchar(20) = NULL,
		@c62 nvarchar(2) = NULL,
		@c63 char(1) = NULL,
		@c64 nvarchar(100) = NULL,
		@c65 numeric(19,6) = NULL,
		@c66 numeric(19,6) = NULL,
		@c67 numeric(19,6) = NULL,
		@c68 int = NULL,
		@pkc1 int = NULL,
		@pkc2 int = NULL,
		@bitmap binary(9)
as
begin  
	declare @primarykey_text nvarchar(100) = ''
if (substring(@bitmap,1,1) & 1 = 1) or
 (substring(@bitmap,1,1) & 2 = 2)
begin 

update [US].[RCT2] set
		[DocNum] = case substring(@bitmap,1,1) & 1 when 1 then @c1 else [DocNum] end,
		[InvoiceId] = case substring(@bitmap,1,1) & 2 when 2 then @c2 else [InvoiceId] end,
		[DocEntry] = case substring(@bitmap,1,1) & 4 when 4 then @c3 else [DocEntry] end,
		[SumApplied] = case substring(@bitmap,1,1) & 8 when 8 then @c4 else [SumApplied] end,
		[AppliedFC] = case substring(@bitmap,1,1) & 16 when 16 then @c5 else [AppliedFC] end,
		[AppliedSys] = case substring(@bitmap,1,1) & 32 when 32 then @c6 else [AppliedSys] end,
		[InvType] = case substring(@bitmap,1,1) & 64 when 64 then @c7 else [InvType] end,
		[DocRate] = case substring(@bitmap,1,1) & 128 when 128 then @c8 else [DocRate] end,
		[Flags] = case substring(@bitmap,2,1) & 1 when 1 then @c9 else [Flags] end,
		[IntrsStat] = case substring(@bitmap,2,1) & 2 when 2 then @c10 else [IntrsStat] end,
		[DocLine] = case substring(@bitmap,2,1) & 4 when 4 then @c11 else [DocLine] end,
		[vatApplied] = case substring(@bitmap,2,1) & 8 when 8 then @c12 else [vatApplied] end,
		[vatAppldFC] = case substring(@bitmap,2,1) & 16 when 16 then @c13 else [vatAppldFC] end,
		[vatAppldSy] = case substring(@bitmap,2,1) & 32 when 32 then @c14 else [vatAppldSy] end,
		[selfInv] = case substring(@bitmap,2,1) & 64 when 64 then @c15 else [selfInv] end,
		[ObjType] = case substring(@bitmap,2,1) & 128 when 128 then @c16 else [ObjType] end,
		[LogInstanc] = case substring(@bitmap,3,1) & 1 when 1 then @c17 else [LogInstanc] end,
		[Dcount] = case substring(@bitmap,3,1) & 2 when 2 then @c18 else [Dcount] end,
		[DcntSum] = case substring(@bitmap,3,1) & 4 when 4 then @c19 else [DcntSum] end,
		[DcntSumFC] = case substring(@bitmap,3,1) & 8 when 8 then @c20 else [DcntSumFC] end,
		[DcntSumSy] = case substring(@bitmap,3,1) & 16 when 16 then @c21 else [DcntSumSy] end,
		[BfDcntSum] = case substring(@bitmap,3,1) & 32 when 32 then @c22 else [BfDcntSum] end,
		[BfDcntSumF] = case substring(@bitmap,3,1) & 64 when 64 then @c23 else [BfDcntSumF] end,
		[BfDcntSumS] = case substring(@bitmap,3,1) & 128 when 128 then @c24 else [BfDcntSumS] end,
		[BfNetDcnt] = case substring(@bitmap,4,1) & 1 when 1 then @c25 else [BfNetDcnt] end,
		[BfNetDcntF] = case substring(@bitmap,4,1) & 2 when 2 then @c26 else [BfNetDcntF] end,
		[BfNetDcntS] = case substring(@bitmap,4,1) & 4 when 4 then @c27 else [BfNetDcntS] end,
		[PaidSum] = case substring(@bitmap,4,1) & 8 when 8 then @c28 else [PaidSum] end,
		[ExpAppld] = case substring(@bitmap,4,1) & 16 when 16 then @c29 else [ExpAppld] end,
		[ExpAppldFC] = case substring(@bitmap,4,1) & 32 when 32 then @c30 else [ExpAppldFC] end,
		[ExpAppldSC] = case substring(@bitmap,4,1) & 64 when 64 then @c31 else [ExpAppldSC] end,
		[Rounddiff] = case substring(@bitmap,4,1) & 128 when 128 then @c32 else [Rounddiff] end,
		[RounddifFc] = case substring(@bitmap,5,1) & 1 when 1 then @c33 else [RounddifFc] end,
		[RounddifSc] = case substring(@bitmap,5,1) & 2 when 2 then @c34 else [RounddifSc] end,
		[InstId] = case substring(@bitmap,5,1) & 4 when 4 then @c35 else [InstId] end,
		[WtAppld] = case substring(@bitmap,5,1) & 8 when 8 then @c36 else [WtAppld] end,
		[WtAppldFC] = case substring(@bitmap,5,1) & 16 when 16 then @c37 else [WtAppldFC] end,
		[WtAppldSC] = case substring(@bitmap,5,1) & 32 when 32 then @c38 else [WtAppldSC] end,
		[LinkDate] = case substring(@bitmap,5,1) & 64 when 64 then @c39 else [LinkDate] end,
		[AmtDifPst] = case substring(@bitmap,5,1) & 128 when 128 then @c40 else [AmtDifPst] end,
		[PaidDpm] = case substring(@bitmap,6,1) & 1 when 1 then @c41 else [PaidDpm] end,
		[DpmPosted] = case substring(@bitmap,6,1) & 2 when 2 then @c42 else [DpmPosted] end,
		[ExpVatSum] = case substring(@bitmap,6,1) & 4 when 4 then @c43 else [ExpVatSum] end,
		[ExpVatSumF] = case substring(@bitmap,6,1) & 8 when 8 then @c44 else [ExpVatSumF] end,
		[ExpVatSumS] = case substring(@bitmap,6,1) & 16 when 16 then @c45 else [ExpVatSumS] end,
		[IsRateDiff] = case substring(@bitmap,6,1) & 32 when 32 then @c46 else [IsRateDiff] end,
		[WtInvCatS] = case substring(@bitmap,6,1) & 64 when 64 then @c47 else [WtInvCatS] end,
		[WtInvCatSF] = case substring(@bitmap,6,1) & 128 when 128 then @c48 else [WtInvCatSF] end,
		[WtInvCatSS] = case substring(@bitmap,7,1) & 1 when 1 then @c49 else [WtInvCatSS] end,
		[OcrCode] = case substring(@bitmap,7,1) & 2 when 2 then @c50 else [OcrCode] end,
		[DocTransId] = case substring(@bitmap,7,1) & 4 when 4 then @c51 else [DocTransId] end,
		[MIEntry] = case substring(@bitmap,7,1) & 8 when 8 then @c52 else [MIEntry] end,
		[OcrCode2] = case substring(@bitmap,7,1) & 16 when 16 then @c53 else [OcrCode2] end,
		[OcrCode3] = case substring(@bitmap,7,1) & 32 when 32 then @c54 else [OcrCode3] end,
		[OcrCode4] = case substring(@bitmap,7,1) & 64 when 64 then @c55 else [OcrCode4] end,
		[OcrCode5] = case substring(@bitmap,7,1) & 128 when 128 then @c56 else [OcrCode5] end,
		[IsSelected] = case substring(@bitmap,8,1) & 1 when 1 then @c57 else [IsSelected] end,
		[WTOnHold] = case substring(@bitmap,8,1) & 2 when 2 then @c58 else [WTOnHold] end,
		[WTOnhldPst] = case substring(@bitmap,8,1) & 4 when 4 then @c59 else [WTOnhldPst] end,
		[baseAbs] = case substring(@bitmap,8,1) & 8 when 8 then @c60 else [baseAbs] end,
		[MIType] = case substring(@bitmap,8,1) & 16 when 16 then @c61 else [MIType] end,
		[DocSubType] = case substring(@bitmap,8,1) & 32 when 32 then @c62 else [DocSubType] end,
		[SpltPmtVAT] = case substring(@bitmap,8,1) & 64 when 64 then @c63 else [SpltPmtVAT] end,
		[EncryptIV] = case substring(@bitmap,8,1) & 128 when 128 then @c64 else [EncryptIV] end,
		[WTSum] = case substring(@bitmap,9,1) & 1 when 1 then @c65 else [WTSum] end,
		[WTSumFC] = case substring(@bitmap,9,1) & 2 when 2 then @c66 else [WTSumFC] end,
		[WTSumSC] = case substring(@bitmap,9,1) & 4 when 4 then @c67 else [WTSumSC] end,
		[SelOrder] = case substring(@bitmap,9,1) & 8 when 8 then @c68 else [SelOrder] end
	where [DocNum] = @pkc1
  and [InvoiceId] = @pkc2
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[DocNum] = ' + convert(nvarchar(100),@pkc1,1) + ', '
				set @primarykey_text = @primarykey_text + '[InvoiceId] = ' + convert(nvarchar(100),@pkc2,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[US].[RCT2]', @param2=@primarykey_text, @param3=13233 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end  
else
begin 

update [US].[RCT2] set
		[DocEntry] = case substring(@bitmap,1,1) & 4 when 4 then @c3 else [DocEntry] end,
		[SumApplied] = case substring(@bitmap,1,1) & 8 when 8 then @c4 else [SumApplied] end,
		[AppliedFC] = case substring(@bitmap,1,1) & 16 when 16 then @c5 else [AppliedFC] end,
		[AppliedSys] = case substring(@bitmap,1,1) & 32 when 32 then @c6 else [AppliedSys] end,
		[InvType] = case substring(@bitmap,1,1) & 64 when 64 then @c7 else [InvType] end,
		[DocRate] = case substring(@bitmap,1,1) & 128 when 128 then @c8 else [DocRate] end,
		[Flags] = case substring(@bitmap,2,1) & 1 when 1 then @c9 else [Flags] end,
		[IntrsStat] = case substring(@bitmap,2,1) & 2 when 2 then @c10 else [IntrsStat] end,
		[DocLine] = case substring(@bitmap,2,1) & 4 when 4 then @c11 else [DocLine] end,
		[vatApplied] = case substring(@bitmap,2,1) & 8 when 8 then @c12 else [vatApplied] end,
		[vatAppldFC] = case substring(@bitmap,2,1) & 16 when 16 then @c13 else [vatAppldFC] end,
		[vatAppldSy] = case substring(@bitmap,2,1) & 32 when 32 then @c14 else [vatAppldSy] end,
		[selfInv] = case substring(@bitmap,2,1) & 64 when 64 then @c15 else [selfInv] end,
		[ObjType] = case substring(@bitmap,2,1) & 128 when 128 then @c16 else [ObjType] end,
		[LogInstanc] = case substring(@bitmap,3,1) & 1 when 1 then @c17 else [LogInstanc] end,
		[Dcount] = case substring(@bitmap,3,1) & 2 when 2 then @c18 else [Dcount] end,
		[DcntSum] = case substring(@bitmap,3,1) & 4 when 4 then @c19 else [DcntSum] end,
		[DcntSumFC] = case substring(@bitmap,3,1) & 8 when 8 then @c20 else [DcntSumFC] end,
		[DcntSumSy] = case substring(@bitmap,3,1) & 16 when 16 then @c21 else [DcntSumSy] end,
		[BfDcntSum] = case substring(@bitmap,3,1) & 32 when 32 then @c22 else [BfDcntSum] end,
		[BfDcntSumF] = case substring(@bitmap,3,1) & 64 when 64 then @c23 else [BfDcntSumF] end,
		[BfDcntSumS] = case substring(@bitmap,3,1) & 128 when 128 then @c24 else [BfDcntSumS] end,
		[BfNetDcnt] = case substring(@bitmap,4,1) & 1 when 1 then @c25 else [BfNetDcnt] end,
		[BfNetDcntF] = case substring(@bitmap,4,1) & 2 when 2 then @c26 else [BfNetDcntF] end,
		[BfNetDcntS] = case substring(@bitmap,4,1) & 4 when 4 then @c27 else [BfNetDcntS] end,
		[PaidSum] = case substring(@bitmap,4,1) & 8 when 8 then @c28 else [PaidSum] end,
		[ExpAppld] = case substring(@bitmap,4,1) & 16 when 16 then @c29 else [ExpAppld] end,
		[ExpAppldFC] = case substring(@bitmap,4,1) & 32 when 32 then @c30 else [ExpAppldFC] end,
		[ExpAppldSC] = case substring(@bitmap,4,1) & 64 when 64 then @c31 else [ExpAppldSC] end,
		[Rounddiff] = case substring(@bitmap,4,1) & 128 when 128 then @c32 else [Rounddiff] end,
		[RounddifFc] = case substring(@bitmap,5,1) & 1 when 1 then @c33 else [RounddifFc] end,
		[RounddifSc] = case substring(@bitmap,5,1) & 2 when 2 then @c34 else [RounddifSc] end,
		[InstId] = case substring(@bitmap,5,1) & 4 when 4 then @c35 else [InstId] end,
		[WtAppld] = case substring(@bitmap,5,1) & 8 when 8 then @c36 else [WtAppld] end,
		[WtAppldFC] = case substring(@bitmap,5,1) & 16 when 16 then @c37 else [WtAppldFC] end,
		[WtAppldSC] = case substring(@bitmap,5,1) & 32 when 32 then @c38 else [WtAppldSC] end,
		[LinkDate] = case substring(@bitmap,5,1) & 64 when 64 then @c39 else [LinkDate] end,
		[AmtDifPst] = case substring(@bitmap,5,1) & 128 when 128 then @c40 else [AmtDifPst] end,
		[PaidDpm] = case substring(@bitmap,6,1) & 1 when 1 then @c41 else [PaidDpm] end,
		[DpmPosted] = case substring(@bitmap,6,1) & 2 when 2 then @c42 else [DpmPosted] end,
		[ExpVatSum] = case substring(@bitmap,6,1) & 4 when 4 then @c43 else [ExpVatSum] end,
		[ExpVatSumF] = case substring(@bitmap,6,1) & 8 when 8 then @c44 else [ExpVatSumF] end,
		[ExpVatSumS] = case substring(@bitmap,6,1) & 16 when 16 then @c45 else [ExpVatSumS] end,
		[IsRateDiff] = case substring(@bitmap,6,1) & 32 when 32 then @c46 else [IsRateDiff] end,
		[WtInvCatS] = case substring(@bitmap,6,1) & 64 when 64 then @c47 else [WtInvCatS] end,
		[WtInvCatSF] = case substring(@bitmap,6,1) & 128 when 128 then @c48 else [WtInvCatSF] end,
		[WtInvCatSS] = case substring(@bitmap,7,1) & 1 when 1 then @c49 else [WtInvCatSS] end,
		[OcrCode] = case substring(@bitmap,7,1) & 2 when 2 then @c50 else [OcrCode] end,
		[DocTransId] = case substring(@bitmap,7,1) & 4 when 4 then @c51 else [DocTransId] end,
		[MIEntry] = case substring(@bitmap,7,1) & 8 when 8 then @c52 else [MIEntry] end,
		[OcrCode2] = case substring(@bitmap,7,1) & 16 when 16 then @c53 else [OcrCode2] end,
		[OcrCode3] = case substring(@bitmap,7,1) & 32 when 32 then @c54 else [OcrCode3] end,
		[OcrCode4] = case substring(@bitmap,7,1) & 64 when 64 then @c55 else [OcrCode4] end,
		[OcrCode5] = case substring(@bitmap,7,1) & 128 when 128 then @c56 else [OcrCode5] end,
		[IsSelected] = case substring(@bitmap,8,1) & 1 when 1 then @c57 else [IsSelected] end,
		[WTOnHold] = case substring(@bitmap,8,1) & 2 when 2 then @c58 else [WTOnHold] end,
		[WTOnhldPst] = case substring(@bitmap,8,1) & 4 when 4 then @c59 else [WTOnhldPst] end,
		[baseAbs] = case substring(@bitmap,8,1) & 8 when 8 then @c60 else [baseAbs] end,
		[MIType] = case substring(@bitmap,8,1) & 16 when 16 then @c61 else [MIType] end,
		[DocSubType] = case substring(@bitmap,8,1) & 32 when 32 then @c62 else [DocSubType] end,
		[SpltPmtVAT] = case substring(@bitmap,8,1) & 64 when 64 then @c63 else [SpltPmtVAT] end,
		[EncryptIV] = case substring(@bitmap,8,1) & 128 when 128 then @c64 else [EncryptIV] end,
		[WTSum] = case substring(@bitmap,9,1) & 1 when 1 then @c65 else [WTSum] end,
		[WTSumFC] = case substring(@bitmap,9,1) & 2 when 2 then @c66 else [WTSumFC] end,
		[WTSumSC] = case substring(@bitmap,9,1) & 4 when 4 then @c67 else [WTSumSC] end,
		[SelOrder] = case substring(@bitmap,9,1) & 8 when 8 then @c68 else [SelOrder] end
	where [DocNum] = @pkc1
  and [InvoiceId] = @pkc2
if @@rowcount = 0
    if @@microsoftversion>0x07320000
		Begin
			if exists (Select * from sys.all_parameters where object_id = OBJECT_ID('sp_MSreplraiserror') and [name] = '@param3')
			Begin
				
				set @primarykey_text = @primarykey_text + '[DocNum] = ' + convert(nvarchar(100),@pkc1,1) + ', '
				set @primarykey_text = @primarykey_text + '[InvoiceId] = ' + convert(nvarchar(100),@pkc2,1)
				exec sp_MSreplraiserror @errorid=20598, @param1=N'[US].[RCT2]', @param2=@primarykey_text, @param3=13233 
			End
			Else
				exec sp_MSreplraiserror @errorid=20598
		End
end 
end

GO

