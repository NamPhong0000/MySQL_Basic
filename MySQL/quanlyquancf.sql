CREATE DATABASE quanlyquancaphe;
USE quanlyquancaphe;

CREATE TABLE LoaiSanPham(
	id INT PRIMARY KEY,
    ten_loai VARCHAR(50) NOT NULL
);

CREATE TABLE SanPham(
	id INT PRIMARY KEY,
    ten_sp VARCHAR(50) NOT NULL UNIQUE,
    gia_ban DECIMAL(10,2) NOT NULL,
    loai_sp_id INT NOT NULL,
    
    FOREIGN KEY (loai_sp_id) REFERENCES LoaiSanPham(id)
);

CREATE TABLE HoaDon(
	id INT PRIMARY KEY,
    ngay_lap DATETIME NOT NULL,
    tong_tien DECIMAL(10,2)
);

CREATE TABLE HoaDonChiTiet(
	hoa_don_id INT NOT NULL,
    san_pham_id INT NOT NULL,
    so_luong TINYINT,
    
    PRIMARY KEY (hoa_don_id, san_pham_id),
    FOREIGN KEY (hoa_don_id) REFERENCES HoaDon(id),
    FOREIGN KEY (san_pham_id) REFERENCES SanPham(id)
);

INSERT INTO LoaiSanPham(id,ten_loai) 
VALUES  (1, 'Cà phê'),
		(2, 'Nước ép'),
        (3, 'Trà trái cây'),
		(4, 'Trà sữa'),
        (5, 'Sinh tố'),
        (6, 'Bánh'),
        (7, 'Đồ ăn nhẹ'),
        (8, 'Đồ nóng');
SELECT * FROM LoaiSanPham;


INSERT INTO SanPham(id,ten_sp,gia_ban,loai_sp_id)
VALUES  (1,"Đen đá", 25000, 1),
		(2,"Nâu đá", 25000, 1),
        (3,"Bạc xỉu", 35000, 1),
        (4,"Cam", 40000, 2),
        (5,"Dưa hấu", 40000, 2),
        (6,"Táo", 30000, 2),
        (7,"Ổi", 20000, 2),
        (8,"Lê", 20000, 2),
        (9,"Trà đào nhiệt đới", 45000, 3),
        (10,"Trà ổi hồng", 45000, 3),
        (11,"Hồng trà", 30000, 4),
        (12,"Trà nhài", 30000, 4),
        (13,"Bơ", 40000, 5),
        (14,"Xoài", 40000, 5),
        (15,"Chuối", 40000, 5),
        (16,"Bánh Tiramisu", 15000, 6),
        (17,"Bánh Chanh leo", 25000, 6),
        (18,"Khô gà", 25000, 7),
        (19,"Khô bò", 25000, 7),
        (20,"Hướng dương", 25000, 7),
        (21,"Trà gừng", 31000, 8),
        (22,"Trà hoa cúc", 31000, 8);
SELECT * FROM SanPham;

-- INSERT INTO SanPham(id, ten_sp, gia_ban, loai_sp_id)
-- VALUES (23,"Cacao nóng", NULL, 8);
-- SELECT id,ten_sp FROM SanPham WHERE gia_ban IS NULL;

-- Đếm các sản phẩm loại bánh trong bảng sản phẩm-- 
SELECT COUNT(loai_sp_id) FROM SanPham WHERE loai_sp_id = 6;

-- IN -- gọi ra những sản phầm nằm trong loại sản phẩm 1,2,3
SELECT * FROM SanPham
WHERE loai_sp_id IN (1,2,3);

-- NOT IN -- gọi ra những sản phầm KHÔNG nằm trong loại sản phẩm 1,2,3
SELECT * FROM SanPham
WHERE loai_sp_id NOT IN (1,2,3);

-- AND -- gọi ra những sản phầm nằm trong loại 1 và giá bán nhỏ hơn 50k
SELECT * FROM SanPham
WHERE loai_sp_id = 1 AND gia_ban < 50000;

-- OR -- gọi ra những sản phầm nằm trong loại 1 hoặc loại 3
SELECT * FROM SanPham
WHERE loai_sp_id = 1 OR loai_sp_id = 3;

INSERT INTO HoaDon(id,ngay_lap,tong_tien)
VALUES  (1,"2026-07-22 07:50:00",50000),
		(2,"2026-07-22 09:12:33",55000),
        (3,"2026-07-22 09:13:01",60000),
        (4,"2026-07-01 09:24:21",65000),
        (5,"2026-07-01 09:36:36",70000),
        (6,"2026-07-01 09:40:10",75000),
        (7,"2026-07-01 09:50:50",80000),
        (8,"2026-07-01 09:55:34",85000),
        (9,"2026-07-01 10:01:43",90000),
        (10,"2026-07-01 10:04:09",95000),
        (11,"2026-07-01 10:10:10",100000),
        (12,"2026-07-01 10:12:03",110000),
        (13,"2026-07-01 10:22:03",25000),
        (14,"2026-07-01 10:37:00",62000),
        (15,"2026-07-01 11:01:02",36000),
        (16,"2026-07-01 11:04:59",67000);
SELECT * FROM HoaDon;
SELECT id,tong_tien 
FROM HoaDon
WHERE tong_tien > 65000;

INSERT INTO HoaDonChiTiet(hoa_don_id,san_pham_id,so_luong)
VALUES  (1,1,1),
		(2,1,2),
        (3,2,3),
        (4,2,2),
        (5,3,3),
        (6,3,1),
        (7,3,4),
        (8,6,4),
        (9,6,3),
        (10,6,2),
        (11,4,1),
        (12,5,3),
        (13,7,1),
        (14,8,2),
        (15,1,1),
        (16,1,2);
SELECT * FROM HoaDonChiTiet;
        
SELECT DISTINCT ten_sp FROM SanPham;

SELECT * FROM HoaDon WHERE ngay_lap BETWEEN '2026-07-01 00:00:00' AND '2026-07-01 23:59:59'  ORDER BY tong_tien DESC;

SELECT dm.ten_loai, sp.ten_sp FROM LoaiSanPham dm
RIGHT JOIN SanPham sp
ON dm.ten_loai = sp.loai_sp_id;


