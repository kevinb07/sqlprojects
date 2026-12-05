create procedure [sp_MSins_GBOOND]
    @c1 int,
    @c2 nvarchar(40),
    @c3 nvarchar(120)
as
begin  
	insert into [GB].[OOND] (
		[IndCode],
		[IndName],
		[IndDesc]
	) values (
		@c1,
		@c2,
		@c3	) 
end

GO

