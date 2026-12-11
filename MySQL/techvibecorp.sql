CREATE DATABASE TechVibeCorp;
USE TechVibeCorp;

CREATE TABLE PhongBan (
	ma_phong INT AUTO_INCREMENT PRIMARY KEY,
    ten_phong VARCHAR (100) NOT NULL UNIQUE,
    dia_diem VARCHAR (150) DEFAULT 'Tầng 5, tòa nhà TechVibe'
);

CREATE TABLE NhanVien (
	ma_nv INT AUTO_INCREMENT PRIMARY KEY,
    ho_ten VARCHAR (100) NOT NULL,
    email VARCHAR (150) NOT NULL UNIQUE,
    luong DECIMAL (10,2) NOT NULL CHECK (luong >= 5000000),
    ngay_vao_lam DATE DEFAULT (CURRENT_DATE),
    ma_phong INT,
    ma_nguoi_quan_ly INT,
    
    FOREIGN KEY (ma_phong) REFERENCES PhongBan(ma_phong) ON DELETE SET NULL,
    FOREIGN KEY (ma_nguoi_quan_ly) REFERENCES NhanVien(ma_nv) ON DELETE SET NULL
);

CREATE TABLE DuAn (
	ma_du_an INT AUTO_INCREMENT PRIMARY KEY,
    ten_da VARCHAR (100) NOT NULL,
	ngan_sach DECIMAL (15,2) NOT NULL,
    ngay_bat_dau DATE,
    ngay_ket_thuc DATE, 
    CONSTRAINT ck_ngay_du_an CHECK (ngay_ket_thuc > ngay_bat_dau)
);

CREATE TABLE PhanCong (
	ma_nhan_vien INT,
    ma_du_an INT,
    vai_tro VARCHAR (50) NOT NULL,
    so_gio FLOAT CHECK (so_gio > 0),
    
    PRIMARY KEY (ma_nhan_vien, ma_du_an),
    FOREIGN KEY (ma_nhan_vien) REFERENCES NhanVien(ma_nv) ON DELETE CASCADE,
    FOREIGN KEY (ma_du_an) REFERENCES DuAn(ma_du_an) ON DELETE CASCADE
);

INSERT INTO PhongBan (ten_phong)
VALUES  ('Ban giám đốc'),
		('Phòng công nghệ'),
        ('Phòng nhân sự');

INSERT INTO NhanVien (ho_ten, email, luong, ma_phong, ma_nguoi_quan_ly)
VALUES  ('Nguyễn Văn A', 'nguyenvana12@gmail.com', 50000000, 1, NULL),
		('Nguyễn Văn B', 'nguyenvanb36@gmail.com', 50000000, 2, NULL);
        
INSERT INTO NhanVien (ho_ten, email, luong, ma_phong, ma_nguoi_quan_ly)
VALUES  ('Nguyễn Văn C', 'nguyenvanc45@gmail.com', 15000000, 2, 1),
        ('Nguyễn Văn D', 'nguyenvand78@gmail.com', 14000000, 2, 2),
        ('Nguyễn Văn E', 'nguyenvane910@gmail.com', 16000000, NULL, 1),
        ('Nguyễn Văn F', 'nguyenvanf1112@gmail.com', 12000000, 3, 2),
        ('Nguyễn Văn G', 'nguyenvang1314@gmail.com', 13000000, 3, 1);
        
INSERT INTO DuAn (ten_da, ngan_sach, ngay_bat_dau, ngay_ket_thuc)
VALUES  ('Hệ thống ERP nội bộ', 150000000.00, '2025-01-01', '2025-12-31'),
		('Ứng dụng Mobile App Khách hàng', 80000000.00, '2025-06-01', '2025-11-30'),
		('Chiến dịch Marketing Thương hiệu 2026', 45000000.00, '2026-01-15', '2026-06-15');

INSERT INTO PhanCong (ma_nhan_vien, ma_du_an, vai_tro, so_gio)
VALUES  (1, 1, 'Quản trị dự án (PM)', 120),
		(3, 1, 'Lập trình viên chính (Lead Developer)', 180),
		(4, 1, 'Kiểm thử viên (Tester)', 80),
		(3, 2, 'Lập trình viên Mobile', 100),
		(6, 3, 'Điều phối viên Sự kiện', 50);

START TRANSACTION;
UPDATE NhanVien SET luong = luong*1.15
WHERE ma_phong = 2;
SELECT * FROM NhanVien WHERE ma_phong = 2;
COMMIT;

START TRANSACTION;
UPDATE NhanVien 
SET ma_nguoi_quan_ly = 1 
WHERE ma_nv = 4;
SELECT * FROM NhanVien WHERE ma_nv IN(3,4);
COMMIT;

SET SQL_SAFE_UPDATES = 0;
START TRANSACTION;
DELETE FROM DuAn WHERE ngan_sach < 50000000;
SELECT * FROM DuAn;
COMMIT;
SET SQL_SAFE_UPDATES = 1;

SELECT 
ho_ten AS 'Họ tên',
email AS 'Email',
luong AS 'Lương'
FROM NhanVien 
ORDER BY luong DESC;

SELECT * FROM NhanVien
WHERE ho_ten LIKE 'N%'
AND luong BETWEEN 15000000 AND 30000000;

SELECT 
pb.ten_phong,
COUNT(nv.ma_nv) AS 'Số lượng nhân viên',
AVG(nv.luong) AS 'Lương trung bình'
FROM PhongBan pb
JOIN NhanVien nv ON pb.ma_phong = nv.ma_nv
GROUP BY pb.ten_phong HAVING AVG(nv.luong) > 18000000;

SELECT * FROM DuAn 
WHERE ngan_sach = (SELECT MAX(ngan_sach) FROM DuAn);

SELECT nv.ho_ten, pb.ten_phong
FROM NhanVien nv
JOIN PhongBan pb
ON nv.ma_phong = pb.ma_phong;

