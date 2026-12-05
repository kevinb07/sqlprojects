create procedure [sp_MSins_GBUFD1]
    @c1 nvarchar(21),
    @c2 smallint,
    @c3 smallint,
    @c4 nvarchar(254),
    @c5 nvarchar(254),
    @c6 datetime
as
begin  
	insert into [GB].[UFD1] (
		[TableID],
		[FieldID],
		[IndexID],
		[FldValue],
		[Descr],
		[FldDate]
	) values (
		@c1,
		@c2,
		@c3,
		@c4,
		@c5,
		@c6	) 
end

GO

