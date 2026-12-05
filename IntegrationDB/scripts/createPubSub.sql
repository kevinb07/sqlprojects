-- Run on Publisher

SET NOCOUNT ON;

DECLARE @source_db			NVARCHAR(50)  = N'OEC_Computers_GB'
      , @pub				NVARCHAR(50)  = N'GB_Pub'
	  , @destination_schema NVARCHAR(25)  = N'GB'

	  , @publisher			NVARCHAR(25)  = N'VMSAPB1SERVER'   
	  
	  , @subscriber		    NVARCHAR(50)  = N'VMSAPB1SERVER'
	  , @destination_db		NVARCHAR(50)  = N'IntegrationDB'	  
	  , @work_directory     NVARCHAR(100) = N'F:\snapshot'
	  , @job_login			NVARCHAR(25)  = N'VMSAPB1SERVER\sqlsa'
	  , @job_password		NVARCHAR(25)  = N'SqlServer2025'

	  , @sqlcmd				NVARCHAR(2000) 

IF NOT EXISTS (	SELECT 1 
				FROM master.sys.databases 
				WHERE [name] = @source_db
			  )
		  THROW 50000, N'Invalid database name. try again!', 1; 

PRINT '-----------------END: Script to be run at Subscriber -------------------'
PRINT ''

IF EXISTS (	SELECT 1 
			FROM master.sys.databases 
			WHERE [name] = @source_db 
			  AND is_published = 0 
			  AND is_subscribed = 0 
			  AND is_merge_published = 0 
			  AND is_distributor = 0
		  )
		BEGIN;
		    PRINT '-----------------BEGIN: Script to be run at Publisher -----------------'
			PRINT '-- Enabling transactional replication on publication database'
			PRINT 'SET NOCOUNT ON;'
			PRINT ''
			PRINT 'USE ' + @source_db + ';'
			PRINT 'GO'
			PRINT ''
			SET @sqlcmd = N'EXEC sp_replicationdboption 
			  @dbName = N''' + @source_db + '''
			, @optname = N''publish''
			, @value = N''true''';
			PRINT @sqlcmd;
			PRINT 'GO';
			PRINT ''
			PRINT '-----------------END: Script to be run at Publisher -----------------'
			PRINT ''
		END;
ELSE 
	BEGIN;
	SET @sqlcmd = N'IF EXISTS ( SELECT 1 FROM ' 
                  + @source_db + '.dbo.syspublications WHERE [name] = ''' 
				  + @pub + ''')'				
				  + 'THROW 50000, ''This publication already EXISTS.'', 1';
	EXEC sp_executesql @sqlcmd;
	END;

PRINT '-----------------BEGIN: Script to be run at Publisher -----------------'
PRINT ''
PRINT 'USE ' + @source_db + ';'
PRINT '-- Creating logreader agent'
SET @sqlcmd = N'EXEC sp_addlogreader_agent
     @job_login = N''' + @job_login + ''' 
   , @job_password = N''' + @job_password + '''
   , @publisher_security_mode = 1
   , @job_name = null';
PRINT @sqlcmd;
PRINT 'GO'
PRINT ''
PRINT '-- Creating publication'
SET @sqlcmd = N'EXEC sp_addpublication
	  @publication = N''' + @pub + '''
	, @description = N''Transactional publication of database ''''' + @source_db + ''''' from Publisher ''''' + @publisher + '''''.''
	, @sync_method = N''concurrent''
	, @retention = 0
    , @allow_push = N''true''
    , @allow_pull = N''true''
	, @allow_anonymous = N''true''
	, @enabled_for_internet = N''false''
	, @snapshot_in_defaultfolder = N''true''
	, @compress_snapshot = N''false''
	, @ftp_port = 21
	, @ftp_login = N''anonymous''
	, @allow_subscription_copy = N''false''
	, @add_to_active_directory = N''false''
	, @repl_freq = N''continuous''
	, @status = N''active''
	, @independent_agent = N''true''
	, @immediate_sync = N''true''
	, @allow_sync_tran = N''false''
	, @autogen_sync_procs = N''false''
	, @allow_queued_tran = N''false''
	, @allow_dts = N''false''
	, @replicate_ddl = 1
	, @allow_initialize_from_backup = N''false''
	, @enabled_for_p2p = N''false''
	, @enabled_for_het_sub = N''false'''
PRINT @sqlcmd;
PRINT 'GO';
PRINT ''
PRINT '-- Creating publication snapshot'
SET @sqlcmd = N'EXEC sp_addpublication_snapshot 
      @publication = N''' + @pub + ''' 
	, @frequency_type = 1
	, @frequency_interval = 0
	, @frequency_relative_interval = 0
	, @frequency_recurrence_factor = 0
	, @frequency_subday = 0
	, @frequency_subday_interval = 0
	, @active_start_time_of_day = 0
	, @active_end_time_of_day = 235959
	, @active_start_date = 0
	, @active_end_date = 0
	, @job_login = ''' + @job_login+ '''
    , @job_password = ''' + @job_password + '''
    , @publisher_security_mode = 1'
PRINT @sqlcmd;
PRINT 'GO';
PRINT ''
PRINT '-- Adding articles for publication'
DECLARE @articles TABLE (id INT IDENTITY(1,1), tableName NVARCHAR(50));
INSERT INTO @articles(tableName) VALUES 
  (N'CDC1'), (N'CRD1'), (N'DPI1'), (N'INV1'), (N'ITR1'), (N'JDT1'), (N'OACT')
, (N'OCDC'), (N'OCQG'), (N'OCRD'), (N'OCRG'), (N'OCRY'), (N'OCTG'), (N'ODPI')
, (N'OINV'), (N'OITR'), (N'OJDT'), (N'OPCH'), (N'OPRC'), (N'OPRJ'), (N'OPYB')
, (N'ORCT'), (N'ORIN'), (N'ORPC'), (N'ORTT'), (N'OVPM'), (N'OVTG'), (N'PCH1')
, (N'RCT2'), (N'RIN1'), (N'RPC1'), (N'TAX1'), (N'OPDN'), (N'PDN1'), (N'OSLP')
, (N'UFD1'), (N'VPM2'), (N'OTAX'), (N'ODLN'), (N'DLN1'), (N'OOND'), (N'OADM')
, (N'INV12'), (N'RIN12'), (N'PCH12'), (N'RPC12'), (N'OFPR')
, (N'OCPR'), (N'ODSC'), (N'ODRF')

DECLARE @articleName NVARCHAR(10), @count INT = 1, @totalarticles INT;
SELECT @totalarticles = COUNT(1) FROM @articles;

WHILE (@count <= @totalarticles)
BEGIN;
	SELECT @articleName = TABLEName FROM @articles WHERE id = @count;

	SET @sqlcmd = N'EXEC sp_addarticle 
			@publication = N''' + @pub + ''' 
		  , @article = N''' + @articleName + ''' 
		  , @source_owner = N''dbo'' 
		  , @source_object = N''' + @articleName + '''
		  , @type = N''logbased''
		  , @description = null
		  , @creation_script = null
	      , @pre_creation_cmd = N''none''
		  , @schema_option = 0x000000000803509F
		  , @identityrangemanagementoption = N''manual''
		  , @destination_table = N''' +  + @articleName + ''' 
		  , @destination_owner = N''' + @destination_schema + '''
		  , @vertical_partition = N''false'' 
		  , @ins_cmd = N''CALL sp_MSins_' + @destination_schema + @articleName + '''
	      , @del_cmd = N''CALL sp_MSdel_' + @destination_schema + @articleName + '''
	      , @upd_cmd = N''SCALL sp_MSupd_' + @destination_schema + @articleName + ''''
	  
	PRINT @sqlcmd;
	PRINT 'GO';
	SET @count += 1;
END;

SET @sqlcmd = N'EXEC sp_addarticle 
			@publication = N''' + @pub + ''' 
		  , @article = N''OUSR'' 
		  , @source_owner = N''dbo'' 
		  , @source_object = N''OUSR''
		  , @type = N''logbased''
		  , @description = null
		  , @creation_script = null
	      , @pre_creation_cmd = N''none''
		  , @schema_option = 0x000000000803509F
		  , @identityrangemanagementoption = N''manual''
		  , @destination_table = N''OUSR''
		  , @destination_owner = N''' + @destination_schema + '''
		  , @vertical_partition = N''true'' 
		  , @ins_cmd = N''CALL sp_MSins_' + @destination_schema + 'OUSR''
	      , @del_cmd = N''CALL sp_MSdel_' + @destination_schema + 'OUSR''
	      , @upd_cmd = N''SCALL sp_MSupd_' + @destination_schema + + 'OUSR'''	  
PRINT @sqlcmd;
PRINT 'GO';

DECLARE @columns TABLE (id INT IDENTITY(1,1), columnName NVARCHAR(50));
INSERT INTO @columns(columnName) VALUES (N'USER_CODE'),(N'U_NAME'),(N'SUPERUSER'),(N'DISCOUNT'),(N'E_MAIL'),(N'userSign'),(N'createDate'),(N'userSign2'),(N'updateDate');

DECLARE @columnName NVARCHAR(10), @totalColumns INT;
SET @count = 1;
SELECT @totalColumns = COUNT(1) FROM @columns;

WHILE (@COUNT <= @totalColumns)
BEGIN;
	SELECT @columnName = columnName FROM @columns WHERE id = @COUNT;

	SET @sqlcmd = N'EXEC sp_articlecolumn 
			@publication = N''' + @pub + ''' 
		  , @article = N''OUSR'' 
		  , @column = N''' + @columnName + '''
		  , @operation = N''add'' 
		  , @force_invalidate_snapshot = 1
		  , @force_reinit_subscription = 1' 
	  
	PRINT @sqlcmd;
	PRINT 'GO';
	SET @count += 1;
END;

SET @sqlcmd = N'EXEC sp_articleview 
			@publication = N''' + @pub + ''' 
		  , @article = N''OUSR'' 
		  , @filter_clause = N'''' 
		  , @force_invalidate_snapshot = 1
		  , @force_reinit_subscription = 1' 
	  
PRINT @sqlcmd;
PRINT 'GO';

PRINT '-----------------END: Script to be run at Publisher -----------------'

PRINT '-----------------BEGIN: Script to be run at Publisher -----------------'
PRINT N'USE ' + @source_db + N';'
PRINT ''
SET @sqlcmd = N'EXEC sp_addsubscription 
	@publication = N''' + @pub + '''
  , @subscriber = N''' + @subscriber + '''
  , @destination_db = N''' + @destination_db + '''
  , @sync_type = N''Automatic''
  , @subscription_type = N''pull''
  , @update_mode = N''read only'''
PRINT @sqlcmd;
PRINT 'GO'
PRINT '-----------------END: Script to be run at Publisher -----------------'
PRINT ''
PRINT'-----------------BEGIN: Script to be run at Subscriber -----------------'
PRINT N'USE ' + @destination_db + N';'
PRINT ''
SET @sqlcmd = N'EXEC sp_addpullsubscription 
	@publisher = N''' + @publisher + '''
  , @publication = N''' + @pub + '''
  , @publisher_db = N''' + @source_db + '''
  , @independent_agent = N''True''
  , @subscription_type = N''pull''
  , @description = N''''
  , @update_mode = N''read only''
  , @immediate_sync = 1'
PRINT @sqlcmd;
PRINT ''
SET @sqlcmd = N'EXEC sp_addpullsubscription_agent 
    @publisher = N''' + @publisher + '''
  , @publisher_db = N''' + @source_db + '''
  , @publication = N''' + @pub + '''
  , @distributor = N''' + @subscriber + '''
  , @distributor_security_mode = 1
  , @distributor_login = N''''
  , @distributor_password = null
  , @enabled_for_syncmgr = N''False''
  , @frequency_type = 64
  , @frequency_interval = 0
  , @frequency_relative_interval = 0
  , @frequency_recurrence_factor = 0
  , @frequency_subday = 0
  , @frequency_subday_interval = 0
  , @active_start_time_of_day = 0
  , @active_end_time_of_day = 235959
  , @active_start_date = 20230713
  , @active_end_date = 99991231
  , @alt_snapshot_folder = N''''
  , @working_directory = N''' + @work_directory + '''
  , @use_ftp = N''False''
  , @job_login = N''' + @job_login + '''
  , @job_password = ''' + @job_password + '''
  , @publication_type = 0'
PRINT @sqlcmd;
PRINT 'GO'
PRINT'-----------------END: Script to be run at Subscriber -----------------'
PRINT ''
PRINT '-----------------BEGIN: Script to be run at Publisher -----------------'
PRINT N'USE ' + @source_db + N';'
PRINT ''
SET @sqlcmd = N'EXEC sp_startpublication_snapshot 
	@publication = N''' + @pub + '''
  , @publisher = null'
PRINT @sqlcmd;
PRINT 'GO'
PRINT '-----------------END: Script to be run at Publisher -----------------'



