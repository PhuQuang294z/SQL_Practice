--viet cau lenh sql
SELECT[ProductName]
FROM[dbo].[Products];

--ten san pham, gia, so luong cua moi don vi
SELECT[ProductName],[UnitPrice],[QuantityPerUnit]
FROM[dbo].[Products];

--ten cong ty cua khach hang, quoc gia
SELECT[CompanyName],[Country]
FROM[dbo].[Customers]

SELECT CompanyName, Country
FROM dbo.Customers;

--cau lenh sql lay ra ten va so dien thoai cua nha cung cap 29
SELECT [CompanyName],[Phone]
FROM[dbo].[Suppliers];

--lay tat ca dl tu bang products
SELECT*
FROM[dbo].[Products];

--lay tat ca dl tu bang customers
SELECT*
FROM dbo.Customers;
--lay tat ca tu bang nha cung cap 29
SELECT*
FROM dbo.Suppliers
 
 --viet cau lenh sql lay ra cac ten quoc gia khac nhau
 --tu bang customers 
 SELECT DISTINCT [Country]
FROM[dbo].[Customers];

--viet cau lenh sql lay ra cac ma bu dien khac nhau
 --tu bang nha cung cap
SELECT DISTINCT[PostalCode]
FROM[dbo].[Suppliers];


-- LAY HO VA DANH HIEU LICH SU CUA NHAN VIEN
SELECT DISTINCT[FirstName],[TitleOfCourtesy]
FROM[dbo].[Employees];
--lay ma don vi van chuyen khac nhau cua cac don hang
SELECT DISTINCT[ShipVia]
FROM[dbo].[Orders];

--SELECT TOP number|percent column_name(s)
--FROM	table_name; Giới hạn số lượng dòng (or %) được trả về khi gọi lệnh SECLECT

SELECT TOP 5*
FROM [dbo].[Customers];
--cau lenh lay ra 30% nhan vien cua cong ty
SELECT TOP 30 PERCENT *
FROM[dbo].[Employees];

--viet cau lenh lay cac ma khach hang trong bang don hang
--voi quy dinh la ma khach hang khong duoc trung
--chi lay 5 dong dau tien

SELECT DISTINCT TOP 5 [CustomerID]
FROM[dbo].[Orders];

--VIET CAU LENH SQL LAY CAC SAN PHAM CO MA THE LOAI K BI TRUNG LAP
--LAY RA 3 DONG DAU TIEN
SELECT DISTINCT TOP 3 [CategoryID]
FROM[dbo].[Products];

--Dat ten thay the Bis Danh -Alias
--SELECT column_name AS alias_name
--FROM table_name; Dat ten thay the cho cac cot
--Giup viec doc va hieu cau lenh sql de dang hon

 SELECT [CompanyName] AS [Company],
 [PostalCode]AS"ma cong ty",
 [City] "Thanh Pho"
 FROM[dbo].[Customers];


 --vd2 viet "LastName" va thay the "Ho","FirstName"va thay the"Ten"
 SELECT [LastName] AS [Ho],
[FirstName] AS [Ten]
 FROM[dbo].[Employees];

 --Vd3 viet cau lenh sql lay ra 15 dong dau tien tat ca cac cot trong bang Orders
 --Dat ten thay the cho bang Orders la"o"

 SELECT TOP 15 [o].*
 FROM[dbo].[Orders] AS[o];

 SELECT TOP 5 [p].
 [ProductName] AS [Ten San Pham],
[SupplierID] AS[Ma Nha Cung Cap],
[CategoryID] As[Ma The Loai]
 FROM[dbo].[Products] AS[p];



 ---SELECT(SELECT*)....FROM:CHON COT TU BANG(CHON HET)
 --SELECT DISTINCT FROM: HIEN RA CAC BANG KHONG TRUNG LAP
 --SELECT TOP ...FROM: HIEN BAO NHIEU DONG
 --SELECT PERCENT...FROM: LAY RA %
 --SELECT  TEN COT AS TEN BIEN THANH ..FROM


