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
END

EXEC sp_GioKham '9:30'


-- Sử dụng 2 bảng Phòng_Thiết bị và Thiết bị để lấy kiểm tra 1 thiết bị bất kỳ với tham số @TenThietBi.
-- Sử dụng điều kiện WHERE để chỉ lấy các bản ghi có tên thiết bị trùng với tham số đầu vào @TenThietBi.
CREATE PROCEDURE proc_thietbi
  @TenThietBi NVARCHAR(100)
AS
BEGIN
  SELECT p.* -- trả về tất cả các cột trong bảng Phòng_Thiết Bị
  FROM Phong_ThietBi pt
  INNER JOIN ThietBi tb ON pt.MaTB = tb.MaTB
  INNER JOIN Phong p ON pt.MaPhong = p.MaPhong
  WHERE tb.TenTB = @TenThietBi;
END

EXEC proc_thietbi @TenThietBi = N'Camera'

-- Sử dụng 2 bảng Thuốc và Loại thuốc để tìm kiếm tên thuốc
CREATE PROCEDURE proc_kiemthuoc 
	@TenLoaiThuoc NVARCHAR(100)
AS
BEGIN
  -- Lấy thông tin của loại thuốc dựa trên tên loại thuốc
  DECLARE @MaLoaiThuoc INT;
  SELECT @MaLoaiThuoc = MaLoaiThuoc FROM LoaiThuoc WHERE TenLoaiThuoc = @TenLoaiThuoc;

  -- Kiểm tra xem loại thuốc có tồn tại không
  IF @MaLoaiThuoc IS NULL
  BEGIN
    RAISERROR('Loại thuốc không tồn tại.', 16, 1);
    RETURN;
  END;

  -- Lấy danh sách các thuốc thuộc loại này
  SELECT T.MaThuoc, T.TenThuoc, T.XuatXu, T.SoLuongHT, T.MaPhong
  FROM Thuoc T
  WHERE T.MaLoaiThuoc = @MaLoaiThuoc;
END;

EXEC proc_kiemthuoc 'Paracetamol';

-----Viết thủ tục nhận vào mã thuoc, xuất ra so luong 
create proc sp_SLthuoc @mathuoc int
as
begin
		select sum(SoLuong) [Số lượng sản phẩm]
		from CTDonKham
		where @mathuoc=MaThuoc
end

declare @math int
exec sp_SLthuoc '6'
-----Viết thủ tục nhận vào tên benh nhan, xuất ra thông tin benh nhan tìm được
create proc sp_TraVeTTBN @tenbn NVARCHAR(100)
as
begin
	select *
	from BenhNhan
	where @tenbn=TenBN
end

declare @tenkh nvarchar(100)
exec sp_TraVeTTBN N'Nhân'
-----Viết thủ tục nhận vào mã thuoc, xuất ra tên và mã loại thuoc
create proc sp_TenVaMaLoaiTH @mathuoc int, @tenthuoc nvarchar(255) out, @maloaithuoc int
as
begin
	select @tenthuoc=TenThuoc, @maloaithuoc=MaLoaiThuoc
	from Thuoc
	where @mathuoc=MaThuoc
end

declare @tenthc nvarchar(255), @maloaithc int
exec sp_TenVaMaLoaiTH '1', @tenthc out, @maloaithc out
select @tenthuoc[Tên thuốc], @maloaithuoc[Mã loại thuốc]
