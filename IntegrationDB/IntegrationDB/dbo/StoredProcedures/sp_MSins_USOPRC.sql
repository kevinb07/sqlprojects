create procedure [sp_MSins_USOPRC]
    @c1 nvarchar(8),
    @c2 nvarchar(30),
    @c3 nvarchar(4),
    @c4 numeric(19,6),
    @c5 char(1),
    @c6 char(1),
    @c7 smallint,
    @c8 smallint,
    @c9 nvarchar(8),
    @c10 datetime,
    @c11 datetime,
    @c12 char(1),
    @c13 int,
    @c14 smallint,
    @c15 datetime,
    @c16 int
as
begin  
	insert into [US].[OPRC] (
		[PrcCode],
		[PrcName],
		[GrpCode],
		[Balance],
		[Locked],
		[DataSource],
		[UserSign],
		[DimCode],
		[CCTypeCode],
		[ValidFrom],
		[ValidTo],
		[Active],
		[LogInstanc],
		[UserSign2],
		[UpdateDate],
		[CCOwner]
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
		@c12,
		@c13,
		@c14,
		@c15,
		@c16	) 
end

GO

