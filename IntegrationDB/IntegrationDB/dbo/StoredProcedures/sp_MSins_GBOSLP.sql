create procedure [sp_MSins_GBOSLP]
    @c1 int,
    @c2 nvarchar(155),
    @c3 nvarchar(50),
    @c4 numeric(19,6),
    @c5 smallint,
    @c6 char(1),
    @c7 char(1),
    @c8 smallint,
    @c9 int,
    @c10 char(1),
    @c11 nvarchar(50),
    @c12 nvarchar(50),
    @c13 nvarchar(50),
    @c14 nvarchar(100),
    @c15 char(1),
    @c16 nvarchar(100)
as
begin  
	insert into [GB].[OSLP] (
		[SlpCode],
		[SlpName],
		[Memo],
		[Commission],
		[GroupCode],
		[Locked],
		[DataSource],
		[UserSign],
		[EmpID],
		[Active],
		[Telephone],
		[Mobil],
		[Fax],
		[Email],
		[DPPStatus],
		[EncryptIV]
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

