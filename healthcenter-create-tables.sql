/*
--------------------------------------------------------------------
© 2023 Team15 All Rights Reserved
--------------------------------------------------------------------
Name   : HealthCenter
Link   : 
Version: 1.0
--------------------------------------------------------------------
*/

USE MASTER
IF EXISTS (SELECT * FROM SYSDATABASES WHERE NAME = 'HealthCenter')
	DROP DATABASE HealthCenter
GO

CREATE DATABASE HealthCenter
GO

USE HealthCenter
GO

/*******************************************************************************
   Tạo các bảng
********************************************************************************/

/** Bảng Nhân Viên **/
CREATE TABLE NhanVien (
  MaNV INT IDENTITY(1,1) NOT NULL,
  HoNV NVARCHAR(20) NOT NULL,
  TenDemNV NVARCHAR(20),
  TenNV NVARCHAR(20) NOT NULL,
  CCCD VARCHAR(12) UNIQUE NOT NULL,
  GioiTinh NCHAR(3) NOT NULL,
  NgaySinh DATE NOT NULL,
  Email VARCHAR(50) UNIQUE,
  SDT CHAR(10) NOT NULL,
  SoNha NVARCHAR(20),
  Duong NVARCHAR(20),
  Quan NVARCHAR(10),
  ThanhPho NVARCHAR(30),
  ChucVu NVARCHAR(50) NOT NULL,
  Luong DECIMAL(10,2),
  PRIMARY KEY (MaNV)
);

/** Bảng Chi Tiết Nhân Viên **/
CREATE TABLE ChiTietNV (
  MaNV INT NOT NULL,
  HocVan NVARCHAR(150) NOT NULL,
  KinhNghiem INT NOT NULL,
  CCHN NVARCHAR(50),
  TinhTrangLV NVARCHAR(50) NOT NULL,
  NgayVaoLam DATE NOT NULL,
  NgayThoiViec DATE,
  PRIMARY KEY (MaNV),
  FOREIGN KEY (MaNV) REFERENCES NhanVien(MaNV)
);

/** Bảng Bằng Cấp **/
CREATE TABLE BangCap (
  MaNV INT NOT NULL,
  BangCap NVARCHAR(150),
  PRIMARY KEY (MaNV, BangCap),
  FOREIGN KEY (MaNV) REFERENCES NhanVien(MaNV)
)

/** Bảng Bác Sĩ **/
CREATE TABLE BacSi (
  MaBS INT NOT NULL,
  ChuyenKhoa NVARCHAR(50) NOT NULL,
  PRIMARY KEY (MaBS),
  FOREIGN KEY (MaBS) REFERENCES NhanVien(MaNV)
);

/** Bảng Phòng **/
CREATE TABLE Phong (
  MaPhong CHAR(3) NOT NULL,
  TenPhong NVARCHAR(100) NOT NULL,
  MaNV INT NOT NULL,
  PRIMARY KEY (MaPhong),
  FOREIGN KEY (MaNV) REFERENCES NhanVien(MaNV)
);

/** Bảng Bệnh Nhân **/
CREATE TABLE BenhNhan (
  MaBN INT IDENTITY (1, 1) NOT NULL,
  HoBN NVARCHAR(20) NOT NULL,
  TenDemBN NVARCHAR(20),
  TenBN NVARCHAR(20) NOT NULL,
  GioiTinhBN NCHAR(3) NOT NULL,
  NgaySinhBN DATE NOT NULL,
  Email VARCHAR(50) UNIQUE,
  SDT CHAR(10) NOT NULL,
  SoNha NVARCHAR(20) NOT NULL,
  Duong NVARCHAR(50) NOT NULL,
  Quan NVARCHAR(30) NOT NULL,
  ThanhPho NVARCHAR(30) NOT NULL,
  MaBS INT NOT NULL,
  PRIMARY KEY (MaBN),
  FOREIGN KEY (MaBS) REFERENCES BacSi(MaBS)
);

/** Bảng Dịch Vụ **/
CREATE TABLE DichVu (
  MaDichVu INT IDENTITY (1, 1) NOT NULL,
  TenDichVu NVARCHAR(30) NOT NULL,
  GiaDichVu DECIMAL(10,2),
  PRIMARY KEY (MaDichVu)
);

/** Bảng Lịch Hẹn **/
CREATE TABLE LichHen (
  MaLH INT IDENTITY (1, 1) NOT NULL,
  GioHen TIME NOT NULL,
  NgayHen DATE NOT NULL,
  TrangThai NVARCHAR(30) NOT NULL,
  MaDichVu INT NOT NULL,
  MaBN INT NOT NULL,
  PRIMARY KEY (MaLH),
  FOREIGN KEY (MaDichVu) REFERENCES DichVu(MaDichVu),
  FOREIGN KEY (MaBN) REFERENCES BenhNhan(MaBN)
);

/** Bảng Nhà cung cấp **/
CREATE TABLE NhaCungCap (
  MaNCC INT IDENTITY (1, 1) NOT NULL,
  TenNCC NVARCHAR(100) NOT NULL,
  Email VARCHAR(50) UNIQUE,
  SDT CHAR(10) NOT NULL,
  DiaChi NVARCHAR(250) NOT NULL,
  PRIMARY KEY (MaNCC)
);

/** Bảng Thiết Bị **/
CREATE TABLE ThietBi (
  MaTB INT IDENTITY (1, 1) NOT NULL,
  TenTB NVARCHAR(100) NOT NULL,
  Nuoc NVARCHAR(30) NOT NULL,
  GiaTB DECIMAL(10,2) NOT NULL,
  NgayMua DATE NOT NULL,
  SoLuongMua SMALLINT NOT NULL,
  TinhTrangTB NVARCHAR(30) NOT NULL,
  MaNCC INT,
  PRIMARY KEY (MaTB),
  FOREIGN KEY (MaNCC) REFERENCES NhaCungCap(MaNCC)
);

/** Bảng Phòng - ThiếtBị **/
CREATE TABLE Phong_ThietBi (
  MaPhong CHAR(3) NOT NULL,
  MaTB INT NOT NULL,
  SoLuongMM INT,
  PRIMARY KEY (MaPhong, MaTB),
  FOREIGN KEY (MaPhong) REFERENCES Phong(MaPhong),
  FOREIGN KEY (MaTB) REFERENCES ThietBi(MaTB)
);

/** Bảng Đơn Khám **/
CREATE TABLE DonKham (
  MaDon INT IDENTITY (1, 1) NOT NULL,
  NgayKham DATE NOT NULL,
  TrieuChung NVARCHAR(255) NOT NULL,
  TongTien DECIMAL(10,2),
  TinhTrang NVARCHAR(40),
  PhuongThucTT NVARCHAR(150),
  MaDichVu INT NOT NULL,
  MaBN INT NOT NULL,
  MaBS INT NOT NULL,
  PRIMARY KEY (MaDon),
  FOREIGN KEY (MaDichVu) REFERENCES DichVu(MaDichVu),
  FOREIGN KEY (MaBN) REFERENCES BenhNhan(MaBN),
  FOREIGN KEY (MaBS) REFERENCES BacSi(MaBS)
);


/** Bảng Loại Thuốc **/
CREATE TABLE LoaiThuoc (
  MaLoaiThuoc INT IDENTITY (1, 1) NOT NULL,
  TenLoaiThuoc NVARCHAR(100) NOT NULL, 
  PRIMARY KEY (MaLoaiThuoc)
);

/** Bảng Thuốc **/
CREATE TABLE Thuoc (
  MaThuoc INT IDENTITY (1, 1) NOT NULL,
  TenThuoc NVARCHAR(255) NOT NULL,
  XuatXu NVARCHAR(10) NOT NULL,
  SoLuongHT INT NOT NULL,
  MaLoaiThuoc INT NOT NULL,
  MaPhong CHAR(3) NOT NULL,
  PRIMARY KEY (MaThuoc),
  FOREIGN KEY (MaLoaiThuoc) REFERENCES LoaiThuoc(MaLoaiThuoc),
  FOREIGN KEY (MaPhong) REFERENCES Phong(MaPhong)
);

/** Bảng Lịch Sử Giá **/
CREATE TABLE LichSuGia (
  NgayHieuLuc DATE NOT NULL,
  MaThuoc INT NOT NULL,
  GiaThuoc DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (NgayHieuLuc, MaThuoc),
  FOREIGN KEY (MaThuoc) REFERENCES Thuoc(MaThuoc)
);

/** Bảng Lịch Sử Nhập **/
CREATE TABLE LichSuNhap (
  NgayNhapThuoc DATE NOT NULL,
  MaThuoc INT NOT NULL,
  SoLuongNhap INT NOT NULL,
  GiaThuoc DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (NgayNhapThuoc, MaThuoc),
  FOREIGN KEY (MaThuoc) REFERENCES Thuoc(MaThuoc)
);

/** Bảng Chi Tiết Đơn Khám **/
CREATE TABLE CTDonKham (
  MaDon INT NOT NULL,
  MaThuoc INT NOT NULL,
  SoLuong INT NOT NULL,
  CachDung NVARCHAR(150) NOT NULL,
  DonGia DECIMAL(10,2) NOT NULL, 
  PRIMARY KEY (MaDon, MaThuoc),
  FOREIGN KEY (MaDon) REFERENCES DonKham(MaDon),
  FOREIGN KEY (MaThuoc) REFERENCES Thuoc(MaThuoc)
);