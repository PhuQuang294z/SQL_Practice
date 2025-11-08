--SELECT MIN(column_name) FROM
--SELECT MAX(column_name)  FROM


--GIA THAP NHAT TRONG BAN PRODCUTS
SELECT MIN([UnitPrice])AS[Min Price]
FROM[dbo].[Products]


--VIET CAU LENH LAY RA NGYA DAT HANG GAN DAY NHAT TU BANG ORDERS
SELECT MAX([OrderDate]) AS [DAYGANHAT]
FROM[dbo].[Orders]



SELECT MAX([UnitsInStock]) AS [MAXSTOCK]
FROM[dbo].[Products]


SELECT MIN([BirthDate]) AS [VERYOLD]
FROM[dbo].[Employees]



--COUNT,SUM,AVG= ĐẾM SỐ LƯỢNG, TÍNH TỔNG, TRUNG BÌNH
--SELECT COUNT(column_name) FROM table_name
--ĐẾM SỐ lượng dữ liệu (khác NULL) trong một cột
--Sử dụng count(*) khi muốn đếm số lượng bản ghi

--dem so luong khach hang trong bang Customers
SELECT COUNT(*)
FROM[dbo].[Customers];


SELECT COUNT(*),
SUM([UnitsInStock]),
AVG([UnitPrice])
FROM[dbo].[Products];


SELECT COUNT(*)
FROM[dbo].[Orders]

SELECT COUNT([OrderID])
FROM[dbo].[Orders]


SELECT AVG([UnitPrice]),
SUM([Quantity])
FROM[dbo].[Order Details]





--SELECT SUM(column_name) FROM table_name;
--Tính tôngt giá trị một cột
--Nếu bất kỳ giá trị trong cột là NULL, kết quả của hàm SUM sẽ là NULL

SELECT SUM([Freight])
FROM [dbo].[Orders];


--SELECT AVG(column_name) FROM table_name;
--Tính giá trị trung bình một cột
--Nếu giá trị trong cột là NULL, kết quả hàm AVG sẽ là NULL
--Nếu 1 vài gái trị là NULL, AVG sẽ bỏ qua các giá trị NULL và tính trung bình cho các giá trị khác

SELECT AVG([Quantity])
FROM[dbo].[Order Details]