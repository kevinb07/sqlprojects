create procedure [sp_MSins_USORTT]
    @c1 datetime,
    @c2 nvarchar(3),
    @c3 numeric(19,6),
    @c4 char(1),
    @c5 smallint,
    @c6 int,
    @c7 datetime,
    @c8 int
as
begin  
	insert into [US].[ORTT] (
		[RateDate],
		[Currency],
		[Rate],
		[DataSource],
		[UserSign],
		[LogInstanc],
		[UpdateDate],
		[UserSign2]
	) values (
		@c1,
		@c2,
		@c3,
		@c4,
		@c5,
		@c6,
		@c7,
		@c8	) 
end

GO

