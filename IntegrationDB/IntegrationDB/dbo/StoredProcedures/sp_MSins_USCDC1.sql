create procedure [sp_MSins_USCDC1]
    @c1 nvarchar(20),
    @c2 int,
    @c3 smallint,
    @c4 numeric(19,6),
    @c5 smallint,
    @c6 smallint
as
begin  
	insert into [US].[CDC1] (
		[CdcCode],
		[LineId],
		[NumOfDays],
		[Discount],
		[Day],
		[Month]
	) values (
		@c1,
		@c2,
		@c3,
		@c4,
		@c5,
		@c6	) 
end

GO

