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

/***************************************************************************************************************************************************************************
   DROP DATABSE NẾU ĐÃ CÓ TỒN TẠI
****************************************************************************************************************************************************************************/

USE MASTER
IF EXISTS (SELECT * FROM SYSDATABASES WHERE NAME = 'HealthCenter')
	DROP DATABASE HealthCenter
GO

CREATE DATABASE HealthCenter
GO

USE HealthCenter
GO

/***************************************************************************************************************************************************************************
   TẠO CÁC BẢNG
****************************************************************************************************************************************************************************/

/*---------------------------------------------------------------------------------------------------------------------------------------------------------------------------

   BẢNG NHÂN VIÊN (NhanVien)
   
   MÔ TẢ: 
   Bảng lưu trữ thông tin chi tiết về các nhân viên trong trung tâm.

---------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

CREATE TABLE NhanVien
(
  MaNV INT IDENTITY(1,1) NOT NULL,      -- Khóa chính: Mã nhân viên (tự động tăng)
  HoNV NVARCHAR(20) NOT NULL,           -- Họ của nhân viên
  TenDemNV NVARCHAR(20),                -- Tên đệm của nhân viên
  TenNV NVARCHAR(20) NOT NULL,          -- Tên của nhân viên
  CCCD VARCHAR(12) UNIQUE NOT NULL,     -- Số CCCD (Chứng minh nhân dân) - Định danh duy nhất
  GioiTinh NCHAR(3) NOT NULL 
  CHECK (GioiTinh IN (N'Nam', N'Nữ')),  -- Giới tính của nhân viên phải là Nam hoặc Nữ
  NgaySinh DATE NOT NULL
  CHECK (NgaySinh <= GETDATE()),         -- Ngày sinh của nhân viên không được lớn hơn ngày hiện tại
  Email VARCHAR(50) UNIQUE NOT NULL,    -- Địa chỉ email của nhân viên (định danh duy nhất)
  SDT CHAR(10) NOT NULL,                -- Số điện thoại của nhân viên (định danh duy nhất)
  SoNha NVARCHAR(20) NOT NULL,          -- Số nhà/địa chỉ của nhân viên
  Duong NVARCHAR(20) NOT NULL,          -- Tên đường của nhân viên
  Quan NVARCHAR(10) NOT NULL,           -- Quận/huyện của nhân viên
  ThanhPho NVARCHAR(30) NOT NULL,       -- Thành phố của nhân viên
  ChucVu NVARCHAR(50) NOT NULL,         -- Chức vụ của nhân viên
  Luong INT CHECK (Luong >= 0),         -- Lương của nhân viên không được âm
  KinhNghiem INT NOT NULL,              -- Kinh nghiệm làm việc của nhân viên
  HocVan NVARCHAR(100) NOT NULL,        -- Trình độ học vấn của nhân viên
  TinhTrangLV BIT NOT NULL,             -- Tình trạng làm việc (1: Đang làm, 0: Nghỉ việc)
  NgayVaoLam DATE NOT NULL,			    -- Ngày vào làm việc của nhân viên
  PRIMARY KEY (MaNV)                    -- Đặt khóa chính cho bảng
);

/*---------------------------------------------------------------------------------------------------------------------------------------------------------------------------

   BẢNG BÁC SĨ (BacSi)
   
   Mô tả:
   Bảng lưu trữ thông tin chi tiết về các bác sĩ trong trung tâm.
  
---------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

CREATE TABLE BacSi
(
  MaBS INT NOT NULL,                     -- Khóa chính: Mã bác sĩ
  ChuyenKhoa NVARCHAR(50) NOT NULL,      -- Chuyên khoa mà bác sĩ chuyên về

  PRIMARY KEY (MaBS),                    -- Đặt khóa chính cho bảng BacSi
  FOREIGN KEY (MaBS) 
  REFERENCES NhanVien(MaNV)				 -- Khóa ngoại tham chiếu đến Mã nhân viên trong bảng NhanVien
  ON DELETE CASCADE ON UPDATE CASCADE
);

/*---------------------------------------------------------------------------------------------------------------------------------------------------------------------------

   BẢNG DƯỢC SĨ (DuocSi)
   
   Mô tả:
   Bảng lưu trữ thông tin về các dược sĩ trong trung tâm..

---------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

CREATE TABLE DuocSi
(
  MaDS INT NOT NULL,                  -- Khóa chính: Mã dược sĩ
  CCHN NVARCHAR(150) NOT NULL,        -- Chứng chỉ hành nghề của dược sĩ

  PRIMARY KEY (MaDS),                 -- Đặt khóa chính cho bảng DuocSi
  FOREIGN KEY (MaDS) 
  REFERENCES NhanVien(MaNV)			  -- Khóa ngoại tham chiếu đến Mã nhân viên trong bảng NhanVien
  ON DELETE CASCADE ON UPDATE CASCADE
);

/*---------------------------------------------------------------------------------------------------------------------------------------------------------------------------

   BẢNG TIẾP TÂN (TiepTan)
   
   Mô tả:
   Bảng lưu trữ thông tin về các nhân viên tiếp tân trong trung tâm.
   
---------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

CREATE TABLE TiepTan
(
  MaTT INT NOT NULL,                  -- Khóa chính: Mã nhân viên tiếp tân
  
  PRIMARY KEY (MaTT),                 -- Đặt khóa chính cho bảng TiepTan
  FOREIGN KEY (MaTT) 
  REFERENCES NhanVien(MaNV)			  -- Khóa ngoại tham chiếu đến Mã nhân viên trong bảng NhanVien
  ON DELETE CASCADE ON UPDATE CASCADE
);

/*---------------------------------------------------------------------------------------------------------------------------------------------------------------------------

   BẢNG QUẢN LÝ THIẾT BỊ (QuanLyTB)
   
   Mô tả:
   Bảng lưu trữ thông tin về các nhân viên quản lý thiết bị trong trung tâm.
   
---------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

CREATE TABLE QuanLyTB
(
  MaQLTB INT NOT NULL,                -- Khóa chính: Mã nhân viên quản lý thiết bị
  
  PRIMARY KEY (MaQLTB),               -- Đặt khóa chính cho bảng QuanLyTB
  FOREIGN KEY (MaQLTB) 
  REFERENCES NhanVien(MaNV)			  -- Khóa ngoại tham chiếu đến Mã nhân viên trong bảng NhanVien
  ON DELETE CASCADE ON UPDATE CASCADE
);

/*---------------------------------------------------------------------------------------------------------------------------------------------------------------------------

   BẢNG PHÒNG (Phong)
   
   Mô tả:
   Bảng lưu trữ thông tin về các phòng trong trung tâm.

---------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

CREATE TABLE Phong
(
  MaPhong CHAR(3) NOT NULL,                -- Khóa chính: Mã phòng
  TenPhong NVARCHAR(100) NOT NULL,         -- Tên phòng
  MaNV INT NOT NULL,                       -- Khóa ngoại: Mã nhân viên quản lý phòng
  PRIMARY KEY (MaPhong),                   -- Đặt khóa chính cho bảng Phong
  FOREIGN KEY (MaNV)
  REFERENCES NhanVien(MaNV)				   -- Khóa ngoại tham chiếu đến Mã nhân viên trong bảng NhanVien
  ON DELETE NO ACTION ON UPDATE CASCADE
);

/*---------------------------------------------------------------------------------------------------------------------------------------------------------------------------

   BẢNG BỆNH NHÂN (BenhNhan)
   
   Mô tả:
   Bảng lưu trữ thông tin chi tiết về các bệnh nhân trong trung tâm.

---------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

CREATE TABLE BenhNhan
(
  MaBN INT IDENTITY (1, 1) NOT NULL,     -- Khóa chính: Mã bệnh nhân (tự động tăng)
  HoBN NVARCHAR(20) NOT NULL,            -- Họ của bệnh nhân
  TenDemBN NVARCHAR(20),                 -- Tên đệm của bệnh nhân
  TenBN NVARCHAR(20) NOT NULL,           -- Tên của bệnh nhân
  GioiTinhBN NCHAR(3) NOT NULL,          -- Giới tính của bệnh nhân
  NgaySinhBN DATE NOT NULL,              -- Ngày sinh của bệnh nhân
  Email VARCHAR(50) UNIQUE,              -- Địa chỉ email của bệnh nhân (định danh duy nhất)
  SDT CHAR(10) UNIQUE NOT NULL,          -- Số điện thoại của bệnh nhân (định danh duy nhất)
  SoNha NVARCHAR(20),                    -- Số nhà/địa chỉ của bệnh nhân
  Duong NVARCHAR(50),                    -- Tên đường của bệnh nhân
  Quan NVARCHAR(30),                     -- Quận/huyện của bệnh nhân
  ThanhPho NVARCHAR(30),                 -- Thành phố của bệnh nhân
  PRIMARY KEY (MaBN)                     -- Đặt khóa chính cho bảng BenhNhan
);

/*---------------------------------------------------------------------------------------------------------------------------------------------------------------------------

   BẢNG LỊCH KHÁM (LichKham)
   
   Mô tả:
   Bảng lưu trữ thông tin về lịch khám giữa bác sĩ và bệnh nhân.

---------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

CREATE TABLE LichKham
(
  MaLK INT IDENTITY (1, 1) NOT NULL,    -- Khóa chính: Mã lịch khám (tự động tăng)
  GioKham TIME NOT NULL,                -- Giờ khám của lịch khám
  NgayKham DATE NOT NULL,               -- Ngày khám của lịch khám
  TrangThai NVARCHAR(30) NOT NULL,      -- Trạng thái của lịch khám (ví dụ: Đã khám, Đang chờ, Hủy lịch)
  MaBS INT NOT NULL,                    -- Mã bác sĩ thực hiện khám
  MaBN INT NOT NULL,                    -- Mã bệnh nhân được khám
  PRIMARY KEY (MaLK),                   -- Đặt khóa chính cho bảng LichKham
  FOREIGN KEY (MaBS) 
  REFERENCES BacSi(MaBS)				-- Khóa ngoại: Liên kết với bảng BacSi
  ON DELETE CASCADE ON UPDATE CASCADE,				
  FOREIGN KEY (MaBN) 
  REFERENCES BenhNhan(MaBN)				-- Khóa ngoại: Liên kết với bảng BenhNhan
  ON DELETE CASCADE ON UPDATE CASCADE
);

/*---------------------------------------------------------------------------------------------------------------------------------------------------------------------------

   BẢNG NHÀ CUNG CẤP (NhaCungCap)
   
   Mô tả:
   Bảng lưu trữ thông tin về các nhà cung cấp trong trung tâm.
   
---------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

CREATE TABLE NhaCungCap
(
  MaNCC INT IDENTITY (1, 1) NOT NULL,    -- Khóa chính: Mã nhà cung cấp (tự động tăng)
  TenNCC NVARCHAR(100) NOT NULL,         -- Tên của nhà cung cấp
  Email VARCHAR(50) UNIQUE,              -- Địa chỉ email của nhà cung cấp (định danh duy nhất)
  SDT CHAR(10) UNIQUE NOT NULL,          -- Số điện thoại của nhà cung cấp (định danh duy nhất)
  DiaChi NVARCHAR(250) NOT NULL,         -- Địa chỉ của nhà cung cấp
  PRIMARY KEY (MaNCC)                    -- Đặt khóa chính cho bảng NhaCungCap
);

/*---------------------------------------------------------------------------------------------------------------------------------------------------------------------------

   BẢNG THIẾT BỊ (ThietBi)
   
   Mô tả:
   Bảng lưu trữ thông tin về các thiết bị trong trung tâm.
   
---------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

CREATE TABLE ThietBi
(
  MaTB INT IDENTITY (1, 1) NOT NULL,     -- Khóa chính: Mã thiết bị (tự động tăng)
  TenTB NVARCHAR(100) NOT NULL,          -- Tên của thiết bị
  Nuoc NVARCHAR(30) NOT NULL,            -- Quốc gia sản xuất của thiết bị
  GiaTB INT NOT NULL
  CHECK (GiaTB >= 0),                    -- Giá mua của thiết bị không được âm
  NgayMua DATE NOT NULL
  CHECK (NgayMua <= GETDATE()),          -- Ngày mua thiết bị không được lớn ngày hiện tại
  SoLuongMua SMALLINT NOT NULL
  CHECK (SoLuongMua >= 0),				 -- Số lượng mua không được âm
  TinhTrangTB NVARCHAR(30) NOT NULL,     -- Tình trạng của thiết bị (hoạt động, hỏng, ...)
  MaNCC INT NOT NULL,                    -- Mã nhà cung cấp liên quan đến thiết bị
  PRIMARY KEY (MaTB),                    -- Đặt khóa chính cho bảng ThietBi
  FOREIGN KEY (MaNCC) 
  REFERENCES NhaCungCap(MaNCC)			 -- Tạo khóa ngoại liên kết với bảng NhaCungCap
  ON DELETE NO ACTION ON UPDATE CASCADE
);

/*---------------------------------------------------------------------------------------------------------------------------------------------------------------------------

   BẢNG PHÒNG - THIẾT BỊ (Phong_ThietBi)
   
   Mô tả:
   Bảng liên kết thông tin về sự kết hợp giữa các phòng và các thiết bị sử dụng trong hệ thống.

---------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

CREATE TABLE Phong_ThietBi
(
  MaPhong CHAR(3) NOT NULL,              -- Mã phòng (khóa ngoại liên kết với bảng Phong)
  MaTB INT NOT NULL,                     -- Mã thiết bị (khóa ngoại liên kết với bảng ThietBi)
  SoLuongMM INT,                         -- Số lượng máy móc mặc định ban đầu (có thể null)
  PRIMARY KEY (MaPhong, MaTB),           -- Khóa chính: Kết hợp giữa Mã phòng và Mã thiết bị
  FOREIGN KEY (MaPhong) 
  REFERENCES Phong(MaPhong)				 -- Tạo khóa ngoại liên kết với bảng Phong
  ON DELETE CASCADE ON UPDATE CASCADE,			 
  FOREIGN KEY (MaTB) 
  REFERENCES ThietBi(MaTB)				 -- Tạo khóa ngoại liên kết với bảng ThietBi
  ON DELETE CASCADE ON UPDATE CASCADE
);

/*---------------------------------------------------------------------------------------------------------------------------------------------------------------------------

   BẢNG ĐƠN THUỐC (DonThuoc)
   
   Mô tả:
   Bảng lưu trữ thông tin về các đơn thuốc được tạo trong hệ thống.
   
---------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

CREATE TABLE DonThuoc
(
  MaDon INT IDENTITY (1, 1) NOT NULL,      -- Khóa chính: Mã đơn thuốc (tự động tăng)
  NgayTao DATE NOT NULL,                   -- Ngày tạo đơn thuốc
  TrieuChung NVARCHAR(255) NOT NULL,       -- Triệu chứng của bệnh nhân
  TongTien INT NOT NULL 
  CHECK (TongTien >= 0),                   -- Tổng tiền của đơn thuốc (Tổng tiền này không được âm)
  TinhTrang NVARCHAR(40),                  -- Tình trạng của đơn thuốc
  PhuongThucTT NVARCHAR(40) NOT NULL,      -- Phương thức thanh toán
  DichVu NVARCHAR(50) NOT NULL,            -- Dịch vụ đi kèm đơn thuốc
  MaBN INT NOT NULL,                       -- Mã bệnh nhân (khóa ngoại liên kết với bảng BenhNhan)
  MaBS INT NOT NULL,                       -- Mã bác sĩ (khóa ngoại liên kết với bảng BacSi)
  PRIMARY KEY (MaDon),                     -- Khóa chính cho bảng
  FOREIGN KEY (MaBN) 
  REFERENCES BenhNhan(MaBN)				   -- Tạo khóa ngoại liên kết với bảng BenhNhan
  ON DELETE CASCADE ON UPDATE CASCADE,			   
  FOREIGN KEY (MaBS) 
  REFERENCES BacSi(MaBS)				   -- Tạo khóa ngoại liên kết với bảng BacSi
  ON DELETE NO ACTION ON UPDATE NO ACTION
);

/*---------------------------------------------------------------------------------------------------------------------------------------------------------------------------

   BẢNG THUỐC (Thuoc)  
   
   Mô tả:
   Bảng lưu trữ thông tin về các loại thuốc trong hệ thống.
   
---------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

CREATE TABLE Thuoc
(
  MaThuoc INT IDENTITY (1, 1) NOT NULL,   -- Khóa chính: Mã thuốc (tự động tăng)
  TenThuoc NVARCHAR(255) NOT NULL,        -- Tên của thuốc
  XuatXu NVARCHAR(10) NOT NULL,           -- Xuất xứ của thuốc
  SoLuongHT INT NOT NULL,                 -- Số lượng hiện tại của thuốc
  NgayNhapThuoc DATE NOT NULL,            -- Ngày nhập thuốc
  Gia INT NOT NULL,                       -- Giá của thuốc
  LoaiThuoc NVARCHAR(255) NOT NULL,       -- Loại thuốc
  MaPhong CHAR(3) NOT NULL,               -- Mã phòng (khóa ngoại liên kết với bảng Phong)
  PRIMARY KEY (MaThuoc),                  -- Khóa chính cho bảng
  FOREIGN KEY (MaPhong)
  REFERENCES Phong(MaPhong)				  -- Tạo khóa ngoại liên kết với bảng Phong
  ON DELETE CASCADE ON UPDATE CASCADE
);

/*---------------------------------------------------------------------------------------------------------------------------------------------------------------------------

   BẢNG CHI TIẾT ĐƠN THUỐC (CTDonThuoc)
   
   Mô tả:
   Bảng lưu trữ thông tin chi tiết về các mục trong đơn thuốc (bao gồm các thuốc được kê đơn).
   
---------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

CREATE TABLE CTDonThuoc
(
  MaDon INT NOT NULL,                    -- Mã đơn thuốc (khóa ngoại liên kết với bảng DonThuoc)
  MaThuoc INT NOT NULL,                  -- Mã thuốc (khóa ngoại liên kết với bảng Thuoc)
  CachDung NVARCHAR(150) NOT NULL,       -- Cách dùng thuốc
  DonGia INT NOT NULL
  CHECK (DonGia >= 0),                   -- Đơn giá của thuốc không được âm
  SoLuong INT NOT NULL 
  CHECK (SoLuong >= 0),                  -- Số lượng thuốc trong đơn không được âm
  DVT NVARCHAR(10) NOT NULL
  CHECK (DVT IN (N'Viên', N'Chai',
  N'Ống', N'Gói', N'Tablet')),           -- Đơn vị tính của thuốc bao gồm Viên, Chai, Ống, Gói, Tablet
  PRIMARY KEY (MaDon, MaThuoc),          -- Khóa chính cho bảng
  FOREIGN KEY (MaDon) 
  REFERENCES DonThuoc(MaDon)			 -- Khóa ngoại liên kết với bảng DonThuoc
  ON DELETE CASCADE
  ON UPDATE CASCADE,			 
  FOREIGN KEY (MaThuoc) 
  REFERENCES Thuoc(MaThuoc)				 -- Khóa ngoại liên kết với bảng Thuoc
  ON DELETE CASCADE
  ON UPDATE CASCADE
);

/*---------------------------------------------------------------------------------------------------------------------------------------------------------------------------

   BẢNG NHÂN VIÊN - BẰNG CẤP

   Mô tả:
   Bảng lưu trữ thông tin về bằng cấp của các nhân viên.

---------------------------------------------------------------------------------------------------------------------------------------------------------------------------*/

CREATE TABLE NhanVien_BangCap
(
  MaNV INT NOT NULL,                      -- Mã nhân viên (khóa ngoại liên kết với bảng NhanVien)
  BangCap NVARCHAR(150) NOT NULL,         -- Bằng cấp của nhân viên
  PRIMARY KEY (BangCap, MaNV),            -- Khóa chính cho bảng
  FOREIGN KEY (MaNV)
  REFERENCES NhanVien(MaNV)				  -- Khóa ngoại liên kết với bảng NhanVien
  ON DELETE CASCADE ON UPDATE CASCADE
);
