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

-- Index cho bảng BenhNhan
CREATE INDEX IDX_HoTenBN ON BenhNhan(HoBN, TenDemBN, TenBN);

-- Index cho bảng LichKham
CREATE INDEX IDX_ThoiGianKham ON LichKham(GioKham, NgayKham);
CREATE INDEX IDX_MaBS_LK ON LichKham(MaBS);
CREATE INDEX IDX_MaBN_LK ON LichKham(MaBN);

-- Index cho bảng DonThuoc
CREATE INDEX IDX_MaBN_DT ON DonThuoc(MaBN);
CREATE INDEX IDX_MaBS_DT ON DonThuoc(MaBS);
CREATE INDEX IDX_TongTien ON DonThuoc(TongTien);

-- Index cho bảng Thuoc
CREATE INDEX IDX_LoaiThuoc ON Thuoc(LoaiThuoc);

-- Index cho bảng CTDonThuoc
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

DECLARE @i INT = 1;
WHILE @i <= 100000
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

-- Lệnh DROP INDEX cho bảng BenhNhan
DROP INDEX IDX_HoTenBN ON BenhNhan;

-- Lệnh DROP INDEX cho bảng LichKham
DROP INDEX IDX_ThoiGianKham ON LichKham;
DROP INDEX IDX_MaBS_LK ON LichKham;
DROP INDEX IDX_MaBN_LK ON LichKham;

-- Lệnh DROP INDEX cho bảng DonThuoc
DROP INDEX IDX_MaBN_DT ON DonThuoc;
DROP INDEX IDX_MaBS_DT ON DonThuoc;
DROP INDEX IDX_TongTien ON DonThuoc;

-- Lệnh DROP INDEX cho bảng Thuoc
DROP INDEX IDX_LoaiThuoc ON Thuoc;

-- Lệnh DROP INDEX cho bảng CTDonThuoc
DROP INDEX IDX_MaDon ON CTDonThuoc;
DROP INDEX IDX_MaThuoc ON CTDonThuoc;


