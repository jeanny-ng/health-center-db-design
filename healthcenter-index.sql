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
CREATE INDEX IDX_ThoiGianKham ON LichKham(GioKham,NgayKham);
CREATE INDEX IDX_MaBS_LK ON LichKham(MaBS);
CREATE INDEX IDX_MaBN_LK ON LichKham(MaBN);
CREATE INDEX IDX_MaBN_DT ON DonThuoc(MaBN);
CREATE INDEX IDX_MaBS_DT ON DonThuoc(MaBS);
CREATE INDEX IDX_TongTien ON DonThuoc(TongTien);
CREATE INDEX IDX_LoaiThuoc ON Thuoc(LoaiThuoc);
CREATE INDEX IDX_MaDon ON CTDonThuoc(MaDon);
CREATE INDEX IDX_MaThuoc ON CTDonThuoc(MaThuoc);


/***************************************************************************************************************************************************************************
   XEM THÔNG TIN INDEX
****************************************************************************************************************************************************************************/

sp_helpindex BenhNhan
sp_helpindex NhanVien
sp_helpindex LichKham
sp_helpindex Thuoc

/***************************************************************************************************************************************************************************
   KIỂM THỬ VỚI INDEX
****************************************************************************************************************************************************************************/

DECLARE @Counter INT = 1;
DECLARE @NumPatients INT = 11116000;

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


DECLARE @i INT = 1;
WHILE @i <= 1000
BEGIN
    INSERT INTO DonThuoc (NgayTao, TrieuChung, TongTien, TinhTrang, PhuongThucTT, DichVu, MaBN, MaBS)
    VALUES (DATEADD(day, @i, GETDATE()), 'Triệu chứng ' + CAST(@i AS NVARCHAR(10)) , @i * 1000, 'Đã khám', 'Tiền mặt', 'Dịch vụ ' + CAST(@i AS NVARCHAR(10)), 1, 1);
    SET @i = @i + 1;
END;

DECLARE @lk INT = 1;
WHILE @lk <= 1000
BEGIN
    INSERT INTO LichKham (GioKham, NgayKham, TrangThai, MaBS, MaBN)
    VALUES (DATEADD(hour, @lk, GETDATE()), DATEADD(day, @lk, GETDATE()), 'Đang chờ', 1, 1);
    SET @lk = @lk + 1;
END;

SET STATISTICS TIME ON

SELECT * FROM BenhNhan WHERE TenBN LIKE '%500'

SET STATISTICS TIME OFF

/***************************************************************************************************************************************************************************
   XÓA INDEX
****************************************************************************************************************************************************************************/

DROP INDEX IDX_HoTenBN ON BenhNhan;
DROP INDEX IDX_SDTBN ON BenhNhan;
DROP INDEX IDX_ThoiGianKham ON LichKham;


