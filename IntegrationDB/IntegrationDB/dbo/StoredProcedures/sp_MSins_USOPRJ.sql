create procedure [sp_MSins_USOPRJ]
    @c1 nvarchar(20),
    @c2 nvarchar(100),
    @c3 char(1),
    @c4 char(1),
    @c5 smallint,
    @c6 datetime,
    @c7 datetime,
    @c8 char(1),
    @c9 int,
    @c10 smallint,
    @c11 datetime,
    @c12 nvarchar(8)
as
begin  
	insert into [US].[OPRJ] (
		[PrjCode],
		[PrjName],
		[Locked],
		[DataSource],
		[UserSign],
		[ValidFrom],
		[ValidTo],
		[Active],
		[LogInstanc],
		[UserSign2],
		[UpdateDate],
		[DTVId]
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
		@c10,
		@c11,
		@c12	) 
end

GO

