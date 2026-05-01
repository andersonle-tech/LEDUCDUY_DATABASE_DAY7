-- 1. Tạo và sử dụng Database
CREATE DATABASE IF NOT EXISTS EDU_PRO;
USE EDU_PRO;

-- 2. Khởi tạo các bảng (Tables)
-- Bảng Giảng Viên
CREATE TABLE GiangVien (
    MaGV VARCHAR(10) PRIMARY KEY,
    TenGV VARCHAR(100) NOT NULL,
    ChuyenMon VARCHAR(100),
    SoDienThoai VARCHAR(15)
);


CREATE TABLE KhoaHoc (
    MaKH VARCHAR(10) PRIMARY KEY,
    TenKH VARCHAR(100) NOT NULL,
    SoTinChi INT DEFAULT 3,
    MaGV VARCHAR(10),
    FOREIGN KEY (MaGV) REFERENCES GiangVien(MaGV) ON DELETE SET NULL
);


CREATE TABLE SinhVien (
    MaSV VARCHAR(10) PRIMARY KEY,
    TenSV VARCHAR(100) NOT NULL,
    NgaySinh DATE NOT NULL,
    GioiTinh VARCHAR(10) CHECK (GioiTinh IN ('Nam', 'Nu', 'Khac')),
    Email VARCHAR(100)
);


CREATE TABLE BangDiem (
    MaSV VARCHAR(10),
    MaKH VARCHAR(10),
    DiemThi DECIMAL(4,2) CHECK (DiemThi >= 0 AND DiemThi <= 10),
    NgayDangKy DATE DEFAULT (CURRENT_DATE),
    PRIMARY KEY (MaSV, MaKH),
    FOREIGN KEY (MaSV) REFERENCES SinhVien(MaSV) ON DELETE CASCADE,
    FOREIGN KEY (MaKH) REFERENCES KhoaHoc(MaKH) ON DELETE CASCADE
);


INSERT INTO GiangVien (MaGV, TenGV, ChuyenMon, SoDienThoai) VALUES
('GV01', 'Nguyen Van A', 'Khoa học máy tính', '0901234567'),
('GV02', 'Tran Thi B', 'Hệ thống thông tin', '0912345678'),
('GV03', 'Le Van C', 'Công nghệ phần mềm', '0923456789');

INSERT INTO KhoaHoc (MaKH, TenKH, SoTinChi, MaGV) VALUES
('KH01', 'Lập trình Web', 3, 'GV01'),
('KH02', 'Cơ sở dữ liệu', 3, 'GV02'),
('KH03', 'Mạng máy tính', 3, 'GV03'),
('KH04', 'Cấu trúc dữ liệu', 4, NULL);

INSERT INTO SinhVien (MaSV, TenSV, NgaySinh, GioiTinh, Email) VALUES
('SV001', 'Pham Minh Tuan', '2005-02-15', 'Nam', 'tuanpm@edupro.vn'),
('SV002', 'Hoang Thu Ha', '2004-11-20', 'Nu', 'haht@edupro.vn'),
('SV003', 'Vu Duc Anh', '2005-08-05', 'Nam', 'anhvd@edupro.vn'),
('SV004', 'Nguyen Mai Lan', '2006-01-10', 'Nu', 'lannm@edupro.vn');

INSERT INTO BangDiem (MaSV, MaKH, DiemThi) VALUES
('SV001', 'KH01', 8.5),  
('SV002', 'KH01', 9.2),  
('SV003', 'KH01', 7.8),   
('SV001', 'KH02', 6.5),   
('SV004', 'KH04', NULL); 

SELECT 
    kh.TenKH AS 'Tên Khóa Học', 
    gv.TenGV AS 'Tên Giảng Viên'
FROM 
    KhoaHoc kh
LEFT JOIN 
    GiangVien gv ON kh.MaGV = gv.MaGV;

SELECT 
    MaSV, 
    TenSV, 
    NgaySinh 
FROM 
    SinhVien
WHERE 
    YEAR(NgaySinh) = 2005;

SELECT 
    sv.TenSV AS 'Tên Sinh Viên', 
    sv.MaSV AS 'Mã SV', 
    bd.DiemThi AS 'Điểm Thi'
FROM 
    SinhVien sv
JOIN 
    BangDiem bd ON sv.MaSV = bd.MaSV
JOIN 
    KhoaHoc kh ON bd.MaKH = kh.MaKH
WHERE 
    kh.TenKH = 'Lập trình Web'
ORDER BY 
    bd.DiemThi DESC;

SELECT 
    sv.TenSV AS 'Tên Sinh Viên', 
    kh.TenKH AS 'Tên Khóa Học', 
    gv.TenGV AS 'Tên Giảng Viên'
FROM 
    SinhVien sv
JOIN 
    BangDiem bd ON sv.MaSV = bd.MaSV
JOIN 
    KhoaHoc kh ON bd.MaKH = kh.MaKH
LEFT JOIN 
    GiangVien gv ON kh.MaGV = gv.MaGV;
