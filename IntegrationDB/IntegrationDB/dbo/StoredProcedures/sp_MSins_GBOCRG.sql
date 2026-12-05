create procedure [sp_MSins_GBOCRG]
    @c1 smallint,
    @c2 nvarchar(100),
    @c3 char(1),
    @c4 char(1),
    @c5 char(1),
    @c6 smallint,
    @c7 smallint,
    @c8 char(1),
    @c9 char(1)
as
begin  
	insert into [GB].[OCRG] (
		[GroupCode],
		[GroupName],
		[GroupType],
		[Locked],
		[DataSource],
		[UserSign],
		[PriceList],
		[DiscRel],
		[EffecPrice]
	) values (
		@c1,
		@c2,
		@c3,
		@c4,
		@c5,
		@c6,
		@c7,
		@c8,
		@c9	) 
end

GO

