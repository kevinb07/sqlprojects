create procedure [sp_MSins_GBOPYB]
    @c1 int,
    @c2 nvarchar(50)
as
begin  
	insert into [GB].[OPYB] (
		[AbsEntry],
		[PayBlock]
	) values (
		@c1,
		@c2	) 
end

GO

