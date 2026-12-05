create procedure [sp_MSins_GBOCQG]
    @c1 smallint,
    @c2 nvarchar(50),
    @c3 smallint,
    @c4 nvarchar(10)
as
begin  
	insert into [GB].[OCQG] (
		[GroupCode],
		[GroupName],
		[UserSign],
		[Filler]
	) values (
		@c1,
		@c2,
		@c3,
		@c4	) 
end

GO

