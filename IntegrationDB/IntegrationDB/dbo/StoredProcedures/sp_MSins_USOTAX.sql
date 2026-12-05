create procedure [sp_MSins_USOTAX]
    @c1 int,
    @c2 nvarchar(20),
    @c3 int,
    @c4 int,
    @c5 char(1)
as
begin  
	insert into [US].[OTAX] (
		[AbsEntry],
		[SrcObjType],
		[SrcObjAbs],
		[OrdinLNum],
		[Cancelled]
	) values (
		@c1,
		@c2,
		@c3,
		@c4,
		@c5	) 
end

GO

