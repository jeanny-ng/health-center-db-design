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
   QUERY VỚI SELECT * FROM
****************************************************************************************************************************************************************************/

SELECT * FROM NhanVien
SELECT * FROM NhanVien_BangCap
SELECT * FROM BacSi
SELECT * FROM BenhNhan
SELECT * FROM DonThuoc
SELECT * FROM LichKham
SELECT * FROM Phong
SELECT * FROM ThietBi
SELECT * FROM Phong_ThietBi
SELECT * FROM NhaCungCap
SELECT * FROM Thuoc
SELECT * FROM CTDonThuoc

/***************************************************************************************************************************************************************************
   RÀNG BUỘC VỚI TRIGGER
****************************************************************************************************************************************************************************/

/*---------------------------------------------------------------------------------------------------------------------------------------------------------------------------

   TRIGGER KIỂM TRA KINH NGHIỆM NHÂN VIÊN (tr_kinhnghiem)
   
   Mô tả: Trigger này ngăn chặn việc chèn dữ liệu nhân viên có kinh nghiệm ít hơn hoặc bằng 2 năm.
   Bảng: NhanVien
   Sự kiện: INSERT
   
   Khi chèn dữ liệu, trigger kiểm tra giá trị cột "KinhNghiem".
   Nếu giá trị <= 2, transaction sẽ bị hoàn tác và in thông báo cảnh báo.

---------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

CREATE TRIGGER tr_KinhNghiemNV
ON NhanVien
FOR INSERT
AS
BEGIN
	DECLARE @exp INT
	SELECT @exp = KinhNghiem FROM inserted
	IF @exp <= 2
	BEGIN
		ROLLBACK TRANSACTION
		RAISERROR(N'Kinh nghiệm nhân viên cần > 2', 16,1)
	END
END

/*---------------------------------------------------------------------------------------------------------------------------------------------------------------------------

   TRIGGER KIỂM TRA LƯƠNG BÁC SĨ TAI MŨI HỌNG (tr_luongbs)
   
   Mô tả: Trigger này ngăn chặn việc cập nhật hoặc chèn dữ liệu nhân viên với chức vụ "Bác sĩ" có mức lương dưới 20.000.000 đồng.
   Bảng: NhanVien
   Sự kiện: INSERT, UPDATE
   
   Khi cập nhật hoặc chèn dữ liệu, trigger kiểm tra giá trị cột "Luong" cho các nhân viên có chức vụ "Bác sĩ".
   Nếu giá trị lương < 20.000.000, transaction sẽ bị hoàn tác và in thông báo cảnh báo.

---------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

CREATE TRIGGER tr_LuongBS
ON NhanVien
FOR INSERT, UPDATE
AS
BEGIN
	DECLARE @luong INT
	SELECT @luong = Luong FROM inserted WHERE ChucVu = N'Bác sĩ'
	IF @luong < 20000000
	BEGIN
		ROLLBACK TRANSACTION
		RAISERROR(N'Lương bác sĩ phải > 20.000.000',16,1)
	END
END

/*---------------------------------------------------------------------------------------------------------------------------------------------------------------------------

   TRIGGER KIỂM TRA SỐ LƯỢNG NHÂN VIÊN (tr_SoLuongNV)
   
   Mô tả: Trigger này ngăn chặn việc cập nhật hoặc chèn dữ liệu nhân viên khi số lượng nhân viên trong bảng "NhanVien" vượt quá 10 người.
   Bảng: NhanVien
   Sự kiện: INSERT, UPDATE
   
   Khi cập nhật hoặc chèn dữ liệu, trigger kiểm tra số lượng bản ghi hiện tại trong bảng "NhanVien".
   Nếu số lượng > 10, transaction sẽ bị hoàn tác và thông báo lỗi cho biết số lượng nhân viên không được vượt quá 10 người.

---------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

CREATE TRIGGER tr_SoLuongNV
ON NhanVien
FOR INSERT,UPDATE
As
BEGIN
	DECLARE @soluong INT
	SELECT @soluong = COUNT(*) FROM NhanVien
	IF @soluong > 10
	BEGIN
		ROLLBACK TRANSACTION
		RAISERROR(N'Số lượng nhân viên không được quá 10 người',16,1)
	END
END

/*---------------------------------------------------------------------------------------------------------------------------------------------------------------------------

   TRIGGER KIỂM TRA THỜI GIAN LỊCH KHÁM (tr_LichKham)
   
   Mô tả: Trigger này kiểm tra xem thời gian lịch khám có nằm trong khoảng thời gian cho phép hay không.
   Bảng: LichKham
   Sự kiện: INSERT, UPDATE
   
   Khi có sự kiện chèn dữ liệu (INSERT) hoặc cập nhật dữ liệu (UPDATE) trong bảng LichKham, trigger này được kích hoạt.
   Trigger kiểm tra thời gian lịch khám từ dòng mới chèn hoặc cập nhật trong bảng inserted.
   Nếu thời gian lịch khám nằm trong khoảng từ 7:00 sáng đến 11:59 sáng hoặc từ 1:00 chiều đến 5:59 chiều,
   giao dịch được tiếp tục và in ra thông báo cho phép đặt lịch.
   Ngược lại, nếu thời gian lịch khám không nằm trong khoảng cho phép,
   giao dịch bị hoàn tác (ROLLBACK TRANSACTION) và in ra một lỗi (RAISEERROR) cùng với thông báo không đặt được lịch hẹn.

---------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

CREATE TRIGGER tr_LichKham
ON LichKham
FOR INSERT, UPDATE
AS
BEGIN

	DECLARE @timehen TIME
	SELECT @timehen = GioKham FROM inserted
	IF (@timehen >= '07:00:00' AND @timehen <= '11:59:59') OR (@timehen >= '13:00:00' AND @timehen <= '17:59:59')
    BEGIN
        PRINT N'Cho phép đặt lịch'
    END
    ELSE
    BEGIN
        RAISERROR(N'Không đặt được lịch hẹn',16,1)
        ROLLBACK TRANSACTION
	END
END

/*---------------------------------------------------------------------------------------------------------------------------------------------------------------------------

   TRIGGER KIỂM TRA NHÂN VIÊN PHÒNG BAN (tr_NhanVien_PhongBan)
   
   Mô tả: Trigger này đảm bảo rằng mỗi nhân viên chỉ được phép làm việc trong một phòng ban.
   Bảng: NhanVien
   Sự kiện: INSERT, UPDATE
   
   Khi có sự kiện chèn (INSERT) hoặc cập nhật (UPDATE) dữ liệu trong bảng NhanVien, trigger sẽ kiểm tra
   xem mỗi nhân viên có tham gia vào không quá một phòng ban. Nếu có nhân viên tham gia vào nhiều hơn một
   phòng ban, giao dịch sẽ bị hoàn tác (ROLLBACK TRANSACTION) và một thông báo lỗi sẽ được hiển thị.

---------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

CREATE TRIGGER tr_NhanVien_PhongBan
ON NhanVien
FOR INSERT, UPDATE
AS
BEGIN
    IF EXISTS (
        SELECT Phong.MaNV
        FROM Phong
        INNER JOIN inserted ON Phong.MaNV = inserted.MaNV
        GROUP BY Phong.MaNV
        HAVING COUNT(*) > 1
    )
    BEGIN
        ROLLBACK TRANSACTION
        RAISERROR(N'Mỗi nhân viên chỉ được làm việc trong một phòng ban', 16, 1)
    END
END;

/*---------------------------------------------------------------------------------------------------------------------------------------------------------------------------

   TRIGGER KIỂM TRA TRẠNG THÁI LỊCH KHÁM (tr_TrangThai)
   
   Mô tả: Trigger này đảm bảo rằng chỉ các giá trị trạng thái hợp lệ (Đã khám, Đang chờ, Hủy lịch) được chèn hoặc cập nhật vào bảng LichKham.
   Bảng: LichKham
   Sự kiện: INSERT, UPDATE
   
   Khi có sự kiện chèn (INSERT) hoặc cập nhật (UPDATE) dữ liệu trong bảng LichKham, trigger này kiểm tra giá trị trạng thái của lịch khám từ
   dòng dữ liệu mới được chèn hoặc cập nhật (sử dụng bảng inserted). Nếu giá trị trạng thái không nằm trong danh sách hợp lệ (Đã khám, Đang chờ,
   Hủy lịch), transaction sẽ bị hoàn tác và một thông báo lỗi sẽ được tạo ra bằng cách sử dụng câu lệnh RAISEERROR.

---------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

CREATE TRIGGER tr_TrangThai
ON LichKham
FOR INSERT, UPDATE
AS
BEGIN
    IF EXISTS (
        SELECT TrangThai
        FROM inserted
        WHERE TrangThai NOT IN (N'Đã khám', N'Đang chờ', N'Hủy lịch')
    )
    BEGIN
        ROLLBACK TRANSACTION
        RAISERROR(N'Trạng thái không hợp lệ cho lịch khám.', 16, 1)
    END
END;

/*---------------------------------------------------------------------------------------------------------------------------------------------------------------------------

   TRIGGER KIỂM TRA NGÀY ĐẶT LỊCH KHÁM (tr_NgayDatLich)
   
   Mô tả: Trigger này đảm bảo rằng ngày bệnh nhân đặt lịch khám không được nhỏ hơn ngày hôm nay.
   Bảng: LichKham
   Sự kiện: INSERT
   
   Khi có sự kiện chèn dữ liệu (INSERT) vào bảng LichKham, trigger này sẽ kiểm tra ngày đặt lịch khám.
   Nếu ngày đặt lịch khám bé hơn ngày hôm nay, giao dịch sẽ bị hoàn tác và in ra một thông báo lỗi.

---------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

CREATE TRIGGER tr_NgayDatLich
ON LichKham
FOR INSERT
AS
BEGIN
    DECLARE @today DATE
    SELECT @today = GETDATE()

    IF EXISTS (
        SELECT NgayKham
        FROM inserted
        WHERE NgayKham < @today
    )
    BEGIN
        ROLLBACK TRANSACTION
        RAISERROR(N'Ngày đặt lịch khám không được nhỏ hơn ngày hôm nay.', 16, 1)
    END
END;

/*---------------------------------------------------------------------------------------------------------------------------------------------------------------------------

   TRIGGER KIỂM TRA NGÀY NHẬP THUỐC (tr_NgayNhapThuoc)
   
   Mô tả: Trigger này đảm bảo rằng ngày nhập thuốc không được lớn hơn ngày hiện tại.
   Bảng: Thuoc
   Sự kiện: INSERT, UPDATE
   
   Khi có sự kiện chèn (INSERT) hoặc cập nhật (UPDATE) dữ liệu trong bảng Thuoc, trigger sẽ kiểm tra
   xem ngày nhập thuốc có lớn hơn ngày hiện tại hay không. Nếu có bản ghi có ngày nhập thuốc lớn hơn
   ngày hiện tại, giao dịch sẽ bị hoàn tác và một thông báo lỗi sẽ được hiển thị.

---------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

CREATE TRIGGER tr_NgayNhapThuoc
ON Thuoc
FOR INSERT, UPDATE
AS
BEGIN
    IF EXISTS (
        SELECT *
        FROM inserted
        WHERE NgayNhapThuoc > GETDATE()
    )
    BEGIN
        ROLLBACK TRANSACTION;
        RAISERROR(N'Ngày nhập thuốc không được lớn hơn ngày hiện tại.', 16, 1);
    END;
END;



