create procedure [sp_MSins_GBOUSR]
    @c1 smallint,
    @c2 nvarchar(25),
    @c3 nvarchar(155),
    @c4 char(1),
    @c5 numeric(19,6),
    @c6 nvarchar(100),
    @c7 smallint,
    @c8 datetime,
    @c9 smallint,
    @c10 datetime
as
begin  
	insert into [GB].[OUSR] (
		[USERID],
		[USER_CODE],
		[U_NAME],
		[SUPERUSER],
		[DISCOUNT],
		[E_Mail],
		[userSign],
		[createDate],
		[userSign2],
		[updateDate]
	) values (
		@c1,
		@c2,
		@c3,
		@c4,
		@c5,
		@c6,
		@c7,
		@c8,
		@c9,
		@c10	) 
end

GO

