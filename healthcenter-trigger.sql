/*
--------------------------------------------------------------------
© 2023 Team15 All Rights Reserved
--------------------------------------------------------------------
Name   : HealthCenter
Link   : 
Version: 1.0
--------------------------------------------------------------------
*/

USE HealthCenter
GO

/*******************************************************************************
   Cài đặt các trigger
********************************************************************************/

-- Kinh nghiệm nhân viên phải >= 2
CREATE TRIGGER tr_kinhnghiem
ON ChiTietNV
FOR INSERT
AS
BEGIN
	DECLARE @exp INT
	SELECT @exp = KinhNghiem FROM inserted
	IF @exp <= 2
	BEGIN
		ROLLBACK TRANSACTION
		PRINT(N'Không phù hợp với tiêu chuẩn')
	END
END

-- Nhân viên không được nhiều hơn 10 người
CREATE TRIGGER tr_soluong10
ON NhanVien
FOR INSERT,UPDATE
As
BEGIN
	DECLARE @soluong INT
	SELECT @soluong = COUNT(*) FROM NhanVien
	IF @soluong > 10
	BEGIN
		ROLLBACK TRANSACTION
		PRINT(N'Số lượng nhân viên không được quá 10 người')
	END
END

-- Lương phải cao hơn 20.000.000 
CREATE TRIGGER tr_luongbs 
ON NhanVien
FOR INSERT,UPDATE
AS
BEGIN
	DECLARE @luong INT
	SELECT @luong = Luong FROM inserted WHERE ChucVu = N'Bác sĩ tai mũi họng'
	IF @luong < 20000000
	BEGIN
		ROLLBACK TRANSACTION
		PRINT(N'Lương bác sĩ tai mũi họng phải > 20.000.000')
	END
END

-- Kiểm tra lịch hẹn có trong thời gian cho phép từ 7h đến 12h và từ 13h đến 18h không
CREATE TRIGGER tr_lichhen
ON LichHen
FOR INSERT, UPDATE
AS
BEGIN
	-- Biến @timehen được khai báo để lưu trữ giá trị thời gian từ dòng mới chèn hoặc cập nhật
	DECLARE @timehen TIME
	-- Sử dụng bảng inserted để lấy giá trị từ dòng thời gian mới được chèn hoặc cập nhật
	SELECT @timehen = GioHen FROM inserted
	IF (@timehen >= '07:00:00' AND @timehen <= '11:59:59') OR (@timehen >= '13:00:00' AND @timehen <= '17:59:59')
    BEGIN
        -- Thực hiện các hành động khi thời gian lịch hẹn hợp lệ
        PRINT N'Cho phép đặt lịch'
    END
    ELSE
    BEGIN
        -- Thực hiện các hành động khi thời gian lịch hẹn không hợp lệ
        PRINT N'Không đặt được lịch hẹn'
        ROLLBACK TRANSACTION
	END
END