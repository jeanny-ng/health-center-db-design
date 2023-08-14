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
   TẠO LOG VỚI TRIGGER
****************************************************************************************************************************************************************************/

CREATE TABLE tr_log(
ThoiGian DATETIME PRIMARY KEY,
NoiDung NVARCHAR(100),
NguoiThucHien NVARCHAR(100)
);

-- Trigger cho việc cập nhật nhân viên
CREATE TRIGGER tr_CapNhatNV
ON NhanVien
AFTER UPDATE
AS
BEGIN
    DECLARE @MaNV INT;
    SELECT @MaNV = MaNV FROM inserted;
    
    INSERT INTO tr_log (ThoiGian, NoiDung, NguoiThucHien)
    VALUES (GETDATE(), N'Cập nhật nhân viên Mã ' + CAST(@MaNV AS NVARCHAR), CURRENT_USER);
END;


-- Trigger cho việc cập nhật phòng
CREATE TRIGGER tr_CapNhatPhong
ON Phong
AFTER UPDATE
AS
BEGIN
    DECLARE @MaPhong CHAR(3);
    SELECT @MaPhong = MaPhong FROM inserted;
    
    INSERT INTO tr_log (ThoiGian, NoiDung, NguoiThucHien)
    VALUES (GETDATE(), N'Cập nhật phòng Mã ' + @MaPhong, CURRENT_USER);
END;



