/***************************************************************************************************************************************************************************
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------
© 2023 Team15 All Rights Reserved
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Name   : HealthCenter
Link   : https://github.com/uiio-ng/health-center-db-design.git
Version: 1.0
Created by: [uiio-ng]
Date created: [12/08/2023]
Last updated : [13/08/2023]
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------
****************************************************************************************************************************************************************************/

USE HealthCenter
GO

/***************************************************************************************************************************************************************************
   CÀI ĐẶT INDEX
****************************************************************************************************************************************************************************/

CREATE INDEX IDX_HoTenBN ON BenhNhan(HoBN,TenDemBN,TenBN);
CREATE INDEX IDX_SDTBN ON BenhNhan(SDT);
CREATE INDEX IDX_HoTenNV ON NhanVien(HoNV,TenDemNV,TenNV);


/***************************************************************************************************************************************************************************
   XEM THÔNG TIN INDEX
****************************************************************************************************************************************************************************/

sp_helpindex BenhNhan

/***************************************************************************************************************************************************************************
   KIỂM THỬ VỚI INDEX
****************************************************************************************************************************************************************************/
DECLARE @Counter INT = 1;
DECLARE @NumPatients INT = 6000;

WHILE @Counter <= @NumPatients
BEGIN
  DECLARE @HoBN NVARCHAR(20) = N'Họ' + CAST(@Counter AS NVARCHAR(10));
  DECLARE @TenDemBN NVARCHAR(20) = N'Tên đệm' + CAST(@Counter AS NVARCHAR(10));
  DECLARE @TenBN NVARCHAR(20) = N'Tên' + CAST(@Counter AS NVARCHAR(10));
  DECLARE @GioiTinhBN NCHAR(3) = CASE WHEN @Counter % 2 = 0 THEN N'Nam' ELSE N'Nữ' END;
  DECLARE @NgaySinhBN DATE = DATEADD(DAY, @Counter, '1990-01-01');
  DECLARE @Email VARCHAR(50) = 'email' + CAST(@Counter AS NVARCHAR(10)) + '@gmail.com';
  DECLARE @SDT CHAR(10) = '012345678' + CAST(@Counter % 10 AS NVARCHAR(1));
  DECLARE @SoNha NVARCHAR(20) = N'Số nhà' + CAST(@Counter AS NVARCHAR(10));
  DECLARE @Duong NVARCHAR(50) = N'Đường' + CAST(@Counter AS NVARCHAR(10));
  DECLARE @Quan NVARCHAR(30) = N'Quận' + CAST(@Counter AS NVARCHAR(10));
  DECLARE @ThanhPho NVARCHAR(30) = N'Thành phố' + CAST(@Counter AS NVARCHAR(10));
  
  INSERT INTO BenhNhan (HoBN, TenDemBN, TenBN, GioiTinhBN, NgaySinhBN, Email, SDT, SoNha, Duong, Quan, ThanhPho)
  VALUES (@HoBN, @TenDemBN, @TenBN, @GioiTinhBN, @NgaySinhBN, @Email, @SDT, @SoNha, @Duong, @Quan, @ThanhPho);
  
  SET @Counter = @Counter + 1;
END;

SET STATISTICS TIME ON

SELECT * FROM BenhNhan WHERE TenBN LIKE '%500'

SET STATISTICS TIME OFF

/***************************************************************************************************************************************************************************
   XÓA INDEX
****************************************************************************************************************************************************************************/

DROP INDEX IDX_TenBN

