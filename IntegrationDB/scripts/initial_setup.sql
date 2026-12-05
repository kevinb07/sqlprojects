USE master;

declare @filepath nvarchar(100) =  N'F:\backup\SBODemoUS.bak'

--restore verifyonly from disk = @filepath;
--restore filelistonly from disk = @filepath;

restore database OEC_Computers_US
from disk = @filepath
with move 'SBODemoUS' to 'F:\Data\SBODemoUS.mdf',
move 'SBODemoUS_log' to 'F:\log\SBODemoUS_log.ldf', replace, stats=10;

-- verify data
select count(*) from OEC_Computers_US.dbo.JDT1;

-- create database for replicated tables
CREATE DATABASE IntegrationDB;
GO

-- create schema for each SAP B1 demo dbs
USE IntegrationDB;
GO

CREATE SCHEMA GB;
GO
CREATE SCHEMA US;
GO

-- Give permissions to sql server service account to F:\snapshot folder
-- Configure replication on sql instance 
-- same server acting as publisher, distributor and subscriber

-- example: create a login for the agents and give it db_owner where needed
use master;
CREATE LOGIN [vmsapb1server\sqlsa] FROM WINDOWS;

USE msdb;         
CREATE USER [vmsapb1server\sqlsa] FOR LOGIN [vmsapb1server\sqlsa];
ALTER ROLE db_owner ADD MEMBER [vmsapb1server\sqlsa];

USE distribution;         
CREATE USER [vmsapb1server\sqlsa] FOR LOGIN [vmsapb1server\sqlsa];
ALTER ROLE db_owner ADD MEMBER [vmsapb1server\sqlsa];

USE IntegrationDB;         
CREATE USER [vmsapb1server\sqlsa] FOR LOGIN [vmsapb1server\sqlsa];
ALTER ROLE db_owner ADD MEMBER [vmsapb1server\sqlsa];

USE OEC_Computers_GB;         
CREATE USER [vmsapb1server\sqlsa] FOR LOGIN [vmsapb1server\sqlsa];
ALTER ROLE db_owner ADD MEMBER [vmsapb1server\sqlsa];

USE OEC_Computers_US;         
CREATE USER [vmsapb1server\sqlsa] FOR LOGIN [vmsapb1server\sqlsa];
ALTER ROLE db_owner ADD MEMBER [vmsapb1server\sqlsa];

-- To avoid re-initiatition droping CDC tables.
-- add_article @pre_creation_cmd = N'none'

-- install on-premises data gateway
-- https://www.microsoft.com/en-us/download/details.aspx?id=53127&googsrc=ai-uk