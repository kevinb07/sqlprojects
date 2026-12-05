create procedure [sp_MSins_USOPYB]
    @c1 int,
    @c2 nvarchar(50)
as
begin  
	insert into [US].[OPYB] (
		[AbsEntry],
		[PayBlock]
	) values (
		@c1,
		@c2	) 
end

GO

