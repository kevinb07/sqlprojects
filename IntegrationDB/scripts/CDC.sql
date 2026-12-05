USE integrationDB
GO
-- Enable CLR
EXEC sp_configure 'clr enabled';  
EXEC sp_configure 'clr enabled' , '1';  
RECONFIGURE;  

-- Enable CDC for database
EXEC sys.sp_cdc_enable_db
GO
-- Disable CDC for database
EXEC sys.sp_cdc_disable_db
GO

-- Enable CDC for a table
EXEC sys.sp_cdc_enable_table
    @source_schema = N'GB',
    @source_name   = N'JDT1',
    @role_name     = NULL,
    @supports_net_changes = 1
GO

SELECT TransId, Line_id, Project, Ref3Line FROM OEC_Computers_GB.dbo.JDT1 where TransId=1 
-- UPDATE OEC_Computers_GB.dbo.JDT1 set Project='2', Ref3Line='test' where TransId=1 

INSERT INTO DBO.JDT1
SELECT 6513
      ,[Line_ID]
      ,[Account]
      ,[Debit]
      ,[Credit]
      ,[SYSCred]
      ,[SYSDeb]
      ,[FCDebit]
      ,[FCCredit]
      ,[FCCurrency]
      ,[DueDate]
      ,[SourceID]
      ,[SourceLine]
      ,[ShortName]
      ,[IntrnMatch]
      ,[ExtrMatch]
      ,[ContraAct]
      ,[LineMemo]
      ,[Ref3Line]
      ,[TransType]
      ,[RefDate]
      ,[Ref2Date]
      ,[Ref1]
      ,[Ref2]
      ,[CreatedBy]
      ,[BaseRef]
      ,[Project]
      ,[TransCode]
      ,[ProfitCode]
      ,[TaxDate]
      ,[SystemRate]
      ,[MthDate]
      ,[ToMthSum]
      ,[UserSign]
      ,[BatchNum]
      ,[FinncPriod]
      ,[RelTransId]
      ,[RelLineID]
      ,[RelType]
      ,[LogInstanc]
      ,[VatGroup]
      ,[BaseSum]
      ,[VatRate]
      ,[Indicator]
      ,[AdjTran]
      ,[RevSource]
      ,[ObjType]
      ,[VatDate]
      ,[PaymentRef]
      ,[SYSBaseSum]
      ,[MultMatch]
      ,[VatLine]
      ,[VatAmount]
      ,[SYSVatSum]
      ,[Closed]
      ,[GrossValue]
      ,[CheckAbs]
      ,[LineType]
      ,[DebCred]
      ,[SequenceNr]
      ,[StornoAcc]
      ,[BalDueDeb]
      ,[BalDueCred]
      ,[BalFcDeb]
      ,[BalFcCred]
      ,[BalScDeb]
      ,[BalScCred]
      ,[IsNet]
      ,[DunWizBlck]
      ,[DunnLevel]
      ,[DunDate]
      ,[TaxType]
      ,[TaxPostAcc]
      ,[StaCode]
      ,[StaType]
      ,[TaxCode]
      ,[ValidFrom]
      ,[GrossValFc]
      ,[LvlUpdDate]
      ,[OcrCode2]
      ,[OcrCode3]
      ,[OcrCode4]
      ,[OcrCode5]
      ,[MIEntry]
      ,[MIVEntry]
      ,[ClsInTP]
      ,[CenVatCom]
      ,[MatType]
      ,[PstngType]
      ,[ValidFrom2]
      ,[ValidFrom3]
      ,[ValidFrom4]
      ,[ValidFrom5]
      ,[Location]
      ,[WTaxCode]
      ,[EquVatRate]
      ,[EquVatSum]
      ,[SYSEquSum]
      ,[TotalVat]
      ,[SYSTVat]
      ,[WTLiable]
      ,[WTLine]
      ,[WTApplied]
      ,[WTAppliedS]
      ,[WTAppliedF]
      ,[WTSum]
      ,[WTSumFC]
      ,[WTSumSC]
      ,[PayBlock]
      ,[PayBlckRef]
      ,[LicTradNum]
      ,[InterimTyp]
      ,[DprId]
      ,[MatchRef]
      ,[Ordered]
      ,[CUP]
      ,[CIG]
      ,[BPLId]
      ,[BPLName]
      ,[VatRegNum]
      ,[SLEDGERF]
      ,[InitRef2]
      ,[InitRef3Ln]
      ,[ExpUUID]
      ,[ExpOPType]
      ,[ExTransId]
      ,[DocArr]
      ,[DocLine]
      ,[MYFtype]
      ,[DocEntry]
      ,[DocNum]
      ,[DocType]
      ,[DocSubType]
      ,[RmrkTmpt]
      ,[CemCode]
      ,[InClassCat]
      ,[InClassTyp]
      ,[ExClassCat]
      ,[ExClassTyp]
      ,[VATClassCa]
      ,[VATClassTy]
      ,[EVatCate]
      ,[EWtPercCat]
      ,[EWtAmount]
      ,[EBVatExCau]
      ,[OrgBPName]
      ,[OrgAccName]
      ,[AllocNum]
      ,[EncryptIV]
      ,[EnLicTradN]
  FROM [OEC_Computers_GB].[dbo].[JDT1]
  where TransId=2 AND Line_ID=0

SELECT Project, Ref3Line FROM IntegrationDB.[GB].JDT1 where TransId=1 

DROP TABLE IF EXISTS #STAGING;
DECLARE @min_lsn binary(10) = sys.fn_cdc_get_min_lsn ( 'GB_JDT1' ); 
DECLARE @to_lsn binary(10) = sys.fn_cdc_get_max_lsn();

SELECT CASE __$operation WHEN 2 THEN 'INS' ELSE 'UPD' END OPS, TransId, Line_ID, Project, Ref3Line
INTO #STAGING
FROM cdc.fn_cdc_get_net_changes_GB_JDT1 (@min_lsn, @to_lsn, 'all') c
WHERE __$operation IN ( 2, 4 )

SELECT * FROM #STAGING;

