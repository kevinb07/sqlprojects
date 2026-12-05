create procedure [sp_MSins_USOCDC]
    @c1 nvarchar(20),
    @c2 nvarchar(100),
    @c3 char(1),
    @c4 char(1),
    @c5 char(1),
    @c6 char(1),
    @c7 char(1)
as
begin  
	insert into [US].[OCDC] (
		[Code],
		[TableDesc],
		[ByDate],
		[Freight],
		[Tax],
		[VatCrctn],
		[BaseDate]
	) values (
		@c1,
		@c2,
		@c3,
		@c4,
		@c5,
		@c6,
		@c7	) 
end

GO

