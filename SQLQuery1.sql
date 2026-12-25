CREATE DATABASE [2500018977];
GO
USE [2500018977];
GO

-- 1. Bảng tài khoản (phục vụ Login & lưu UserID trên hóa đơn)
CREATE TABLE TaiKhoan (
    MaTK INT PRIMARY KEY IDENTITY(1,1),
    TenDangNhap NVARCHAR(50) NOT NULL UNIQUE,
    MatKhau NVARCHAR(50) NOT NULL, -- lưu dạng thường cho đơn giản khi làm bài học
    HoTen NVARCHAR(100) NOT NULL
);
GO

-- 2. Bảng sản phẩm (giữ nguyên 4 món của ní)
CREATE TABLE SanPham (
    MaSP INT PRIMARY KEY IDENTITY(1,1),
    TenSP NVARCHAR(100) NOT NULL,
    MoTa NVARCHAR(255),
    Gia DECIMAL(18, 0) NOT NULL
);
GO

-- 3. Bảng giỏ hàng
CREATE TABLE GioHang (
    MaGH INT PRIMARY KEY IDENTITY(1,1),
    MaTK INT NOT NULL FOREIGN KEY REFERENCES TaiKhoan(MaTK),
    MaSP INT NOT NULL FOREIGN KEY REFERENCES SanPham(MaSP),
    SoLuong INT NOT NULL DEFAULT 1
);
GO

-- 4. Bảng hóa đơn
CREATE TABLE HoaDon (
    MaHD INT PRIMARY KEY IDENTITY(1,1),
    MaTK INT NOT NULL FOREIGN KEY REFERENCES TaiKhoan(MaTK),
    NgayThanhToan DATETIME NOT NULL DEFAULT GETDATE(),
    TongTien DECIMAL(18, 0) NOT NULL
);
GO

-- 5. Bảng chi tiết hóa đơn
CREATE TABLE ChiTietHoaDon (
    MaCT INT PRIMARY KEY IDENTITY(1,1),
    MaHD INT NOT NULL FOREIGN KEY REFERENCES HoaDon(MaHD),
    MaSP INT NOT NULL FOREIGN KEY REFERENCES SanPham(MaSP),
    SoLuong INT NOT NULL,
    DonGia DECIMAL(18, 0) NOT NULL
);
GO

-- Dữ liệu mẫu
INSERT INTO TaiKhoan (TenDangNhap, MatKhau, HoTen) VALUES
(N'admin', N'123', N'Quản trị viên');
GO

INSERT INTO SanPham (TenSP, MoTa, Gia) VALUES
(N'Trà sữa khoai môn nghiền', N'Vị khoai môn bùi béo kết hợp trân châu dẻo mềm.', 29000),
(N'Trà sữa socola kem cheese', N'Socola đậm vị phủ lớp kem phô mai mặn béo.', 35000),
(N'Trà sữa thái xanh', N'Hương trà xanh Thái Lan thơm mát, ngọt dịu.', 25000),
(N'Trà sữa đường đen trân châu', N'Sữa tươi hòa quyện sốt đường đen và trân châu nóng.', 33000);
GO