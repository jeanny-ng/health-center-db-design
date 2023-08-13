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
   CÀI ĐẶT STORE PROCEDURE
****************************************************************************************************************************************************************************/

/*---------------------------------------------------------------------------------------------------------------------------------------------------------------------------
   
   Thủ tục sp_GioKham
   
   Mô tả: Thủ tục này được sử dụng để truy vấn danh sách các lịch khám dựa trên thời gian khám cho trung tâm y tế.
   
   Tham số:
   @gioKham - Thời gian khám cần tìm kiếm
   
   Kết quả:
   - Trả về danh sách các lịch khám có thời gian khám tương ứng với tham số đầu vào.
   - In ra thông báo nếu không có lịch khám nào vào thời gian đã cho.
   
   Lưu ý:
   - Thời gian khám được truyền dưới dạng chuỗi TIME (HH:MM).
   - Thủ tục này không thay đổi dữ liệu.

---------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

CREATE PROCEDURE sp_GioKham
  @gioKham TIME
AS
BEGIN
  SELECT LichKham.MaLK, LichKham.GioKham, LichKham.NgayKham, LichKham.TrangThai
  FROM LichKham
  WHERE LichKham.GioKham = @gioKham
   IF NOT EXISTS (SELECT 1 FROM LichKham WHERE GioKham = @gioKham)
    BEGIN
        RAISERROR ('Không có lịch khám nào vào thời gian đã cho', 16,1);
    END
END

SELECT * FROM LichKham

EXEC sp_GioKham '11:30'

/*---------------------------------------------------------------------------------------------------------------------------------------------------------------------------
    
	Thủ tục lưu trữ: sp_ThemBenhNhan
    Mô tả: Thủ tục lưu trữ này được sử dụng để thêm thông tin bệnh nhân vào bảng 'BenhNhan'.
    
    Tham số:
        @HoBN NVARCHAR(20) - Họ của bệnh nhân.
        @TenDemBN NVARCHAR(20) - Tên đệm của bệnh nhân.
        @TenBN NVARCHAR(20) - Tên của bệnh nhân.
        @GioiTinhBN NCHAR(3) - Giới tính của bệnh nhân.
        @NgaySinhBN DATE - Ngày sinh của bệnh nhân.
        @Email VARCHAR(50) - Địa chỉ email của bệnh nhân.
        @SDT CHAR(10) - Số điện thoại của bệnh nhân.
        @SoNha NVARCHAR(20) - Số nhà của địa chỉ bệnh nhân.
        @Duong NVARCHAR(50) - Tên đường của địa chỉ bệnh nhân.
        @Quan NVARCHAR(30) - Quận của địa chỉ bệnh nhân.
        @ThanhPho NVARCHAR(30) - Thành phố của địa chỉ bệnh nhân.
    
---------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

CREATE PROCEDURE sp_ThemBenhNhan
    @HoBN NVARCHAR(20),
    @TenDemBN NVARCHAR(20),
    @TenBN NVARCHAR(20),
    @GioiTinhBN NCHAR(3),
    @NgaySinhBN DATE,
    @Email VARCHAR(50),
    @SDT CHAR(10),
    @SoNha NVARCHAR(20),
    @Duong NVARCHAR(50),
    @Quan NVARCHAR(30),
    @ThanhPho NVARCHAR(30)
AS
BEGIN
    INSERT INTO BenhNhan (HoBN, TenDemBN, TenBN, GioiTinhBN, NgaySinhBN, Email, SDT, SoNha, Duong, Quan, ThanhPho)
    VALUES (@HoBN, @TenDemBN, @TenBN, @GioiTinhBN, @NgaySinhBN, @Email, @SDT, @SoNha, @Duong, @Quan, @ThanhPho);
END;

/*---------------------------------------------------------------------------------------------------------------------------------------------------------------------------

    Thủ tục lưu trữ: sp_SuaThongTinBenhNhan
    Mô tả: Thủ tục lưu trữ này được sử dụng để cập nhật thông tin bệnh nhân trong bảng 'BenhNhan'.
    
    Tham số:
        @MaBN INT - ID duy nhất để xác định bệnh nhân.
        @HoBN NVARCHAR(20) - Họ của bệnh nhân.
        @TenDemBN NVARCHAR(20) - Tên đệm của bệnh nhân.
        @TenBN NVARCHAR(20) - Tên của bệnh nhân.
        @GioiTinhBN NCHAR(3) - Giới tính của bệnh nhân.
        @NgaySinhBN DATE - Ngày sinh của bệnh nhân.
        @Email VARCHAR(50) - Địa chỉ email của bệnh nhân.
        @SDT CHAR(10) - Số điện thoại của bệnh nhân.
        @SoNha NVARCHAR(20) - Số nhà của địa chỉ bệnh nhân.
        @Duong NVARCHAR(50) - Tên đường của địa chỉ bệnh nhân.
        @Quan NVARCHAR(30) - Quận của địa chỉ bệnh nhân.
        @ThanhPho NVARCHAR(30) - Thành phố của địa chỉ bệnh nhân.
    
---------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

CREATE PROCEDURE sp_SuaThongTinBenhNhan
    @MaBN INT,
    @HoBN NVARCHAR(20),
    @TenDemBN NVARCHAR(20),
    @TenBN NVARCHAR(20),
    @GioiTinhBN NCHAR(3),
    @NgaySinhBN DATE,
    @Email VARCHAR(50),
    @SDT CHAR(10),
    @SoNha NVARCHAR(20),
    @Duong NVARCHAR(50),
    @Quan NVARCHAR(30),
    @ThanhPho NVARCHAR(30)
AS
BEGIN
    UPDATE BenhNhan
    SET HoBN = @HoBN, TenDemBN = @TenDemBN, TenBN = @TenBN, GioiTinhBN = @GioiTinhBN, NgaySinhBN = @NgaySinhBN,
        Email = @Email, SDT = @SDT, SoNha = @SoNha, Duong = @Duong, Quan = @Quan, ThanhPho = @ThanhPho
    WHERE MaBN = @MaBN;
END;

/*---------------------------------------------------------------------------------------------------------------------------------------------------------------------------

    Thủ tục lưu trữ: sp_XoaBenhNhan
    Mô tả: Thủ tục lưu trữ này được sử dụng để xóa thông tin bệnh nhân khỏi bảng 'BenhNhan'.
    
    Tham số:
        @MaBN INT - ID duy nhất để xác định bệnh nhân.

---------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

CREATE PROCEDURE sp_XoaBenhNhan
    @MaBN INT
AS
BEGIN
    DELETE FROM BenhNhan
    WHERE MaBN = @MaBN;
END;

/*---------------------------------------------------------------------------------------------------------------------------------------------------------------------------

    Thủ tục lưu trữ: proc_ThietBi
    Mô tả: Thủ tục lưu trữ này truy vấn thông tin về các phòng chứa một thiết bị cụ thể dựa trên tên thiết bị.
    
    Tham số:
        @TenThietBi NVARCHAR(100) - Tên của thiết bị cần tìm.

---------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

CREATE PROCEDURE proc_ThietBi
  @TenThietBi NVARCHAR(100)
AS
BEGIN
  SELECT p.*
  FROM Phong_ThietBi pt
  INNER JOIN ThietBi tb ON pt.MaTB = tb.MaTB
  INNER JOIN Phong p ON pt.MaPhong = p.MaPhong
  WHERE tb.TenTB = @TenThietBi;
END

EXEC proc_thietbi @TenThietBi = N'Camera'

/*---------------------------------------------------------------------------------------------------------------------------------------------------------------------------

    Thủ tục lưu trữ: proc_TimKiemTenThuoc
    Mô tả: Thủ tục lưu trữ này tìm kiếm thuốc trong bảng 'Thuoc' dựa trên tên thuốc được cung cấp.
    
    Tham số:
        @TenThuoc NVARCHAR(255) - Tên thuốc cần tìm kiếm

---------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

CREATE PROCEDURE proc_TimKiemTenThuoc
  @TenThuoc NVARCHAR(255)
AS
BEGIN
  SELECT *
  FROM Thuoc
  WHERE TenThuoc LIKE '%' + @TenThuoc + '%';
END;

EXEC proc_TimKiemTenThuoc @TenThuoc = N'Halothan';


/*---------------------------------------------------------------------------------------------------------------------------------------------------------------------------

    Stored Procedure: proc_TinhDoanhThu
    Mô tả: Thủ tục lưu trữ này tính tổng doanh thu từ bảng đơn thuốc.
 
---------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

CREATE PROCEDURE proc_TinhDoanhThu
AS
BEGIN
    SELECT SUM(Gia) AS TongDoanhThu
    FROM Thuoc;
END;

/*---------------------------------------------------------------------------------------------------------------------------------------------------------------------------

    Function: fn_TinhTrungBinhGiaThuoc
    Mô tả: Hàm này tính trung bình giá thuốc từ bảng đơn thuốc.
    
---------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

CREATE FUNCTION fn_TinhTrungBinhGiaThuoc
()
RETURNS DECIMAL(18, 2)
AS
BEGIN
    DECLARE @TrungBinhGia DECIMAL(18, 2);
    
    SELECT @TrungBinhGia = AVG(Gia)
    FROM Thuoc;
    
    RETURN @TrungBinhGia;
END;

SELECT dbo.fn_TinhTrungBinhGiaThuoc() AS TrungBinhGiaThuoc;
EXEC proc_TinhDoanhThu;


/*---------------------------------------------------------------------------------------------------------------------------------------------------------------------------

    Function: fn_TinhDoanhThuTrungBinhThang
    Mô tả: Hàm này tính trung bình doanh thu từ việc bán thuốc trong một tháng cụ thể.
    
    Tham số:
        @Thang INT - Tháng cần tính toán.
        @Nam INT - Năm cần tính toán.
    
---------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

CREATE FUNCTION fn_TinhDoanhThuTrungBinhThang
(
    @Thang INT,
    @Nam INT
)
RETURNS DECIMAL(18, 2)
AS
BEGIN
    DECLARE @DoanhThu DECIMAL(18, 2);
    
    SELECT @DoanhThu = AVG(Gia * SoLuongHT)
    FROM Thuoc
    WHERE MONTH(NgayNhapThuoc) = @Thang AND YEAR(NgayNhapThuoc) = @Nam;
    
    RETURN @DoanhThu;
END;

