CREATE DATABASE techmart;
USE techmart;

CREATE TABLE DanhMuc (
	id INT AUTO_INCREMENT PRIMARY KEY,
	ma_danh_muc CHAR(5) NOT NULL UNIQUE,
	ten_danh_muc VARCHAR(100) NOT NULL
);

CREATE TABLE SanPham (
	id INT AUTO_INCREMENT PRIMARY KEY,
	ma_sp VARCHAR(20) NOT NULL UNIQUE,
	ten_sp VARCHAR(150) NOT NULL,
	gia_ban DECIMAL(12,2) DEFAULT 0,
	so_luong_kho INT UNSIGNED DEFAULT 0,
	danh_muc_id INT,
    
    FOREIGN KEY (danh_muc_id) REFERENCES DanhMuc(id)
);

CREATE TABLE KhachHang (
	id INT AUTO_INCREMENT PRIMARY KEY,
	ho_ten Char (100) NOT NULL,
	tuoi TINYINT UNSIGNED CHECK (tuoi >= 18 AND tuoi <= 120),
	so_dien_thoai VARCHAR(15) UNIQUE,
	email VARCHAR(100) UNIQUE,
	cccd CHAR(12) UNIQUE,
	trang_thai BOOLEAN DEFAULT 1 
);

CREATE TABLE DonHang (
	id INT AUTO_INCREMENT PRIMARY KEY,
	ma_don VARCHAR (20) NOT NULL UNIQUE,
	khach_hang_id INT NOT NULL,
	ngay_dat DATETIME DEFAULT CURRENT_TIMESTAMP,
	trang_thai_don ENUM('Cho_Xuly', 'Dang_Giao', 'Da_Giao', 'Da_Huy') DEFAULT 'Cho_Xuly',
    
    FOREIGN KEY (khach_hang_id) REFERENCES KhachHang(id)
);

CREATE TABLE ChiTietDonHang (
	don_hang_id INT, 
	san_pham_id INT,
	so_luong INT UNSIGNED NOT NULL,
	don_gia DECIMAL(12,2) NOT NULL,
	
    PRIMARY KEY (don_hang_id, san_pham_id),
    FOREIGN KEY (don_hang_id) REFERENCES DonHang (id),
    FOREIGN KEY (san_pham_id) REFERENCES SanPham (id)
);

-- =====================================================================
								-- DML
-- =====================================================================

-------------- INSERT Dữ Liệu ------------- 
INSERT INTO DanhMuc (ma_danh_muc, ten_danh_muc) 
VALUES  ('DM001', 'Điện thoại'),
		('DM002', 'Laptop'),
		('DM003', 'Phụ kiện'),
		('DM004', 'Thiết bị âm thanh'); -- Danh mục này sẽ bỏ trống (ko có sản phẩm)

INSERT INTO SanPham (ma_sp, ten_sp, gia_ban, so_luong_kho, danh_muc_id)
VALUES  ('SP001', 'Iphone 15 Pro Max', 18800000, 31, 1),
		('SP002', 'Samsung Galaxy S24 Ultra', 21500000, 60, 1),
		('SP003', 'Asus VivoBook Flip 14', 24900000, 22,2 ),
		('SP004', 'Laptop Acer Gaming Aspire 7 A715-59G-57TU', 22490000, 66, 2),
        ('SP005', 'Bàn phím không dây Logitech MX Keys mini', 2450000, 12, 3),
        ('SP006', 'Chuột không dây Logitech MX Master 4', 2890000, 71, 3),
		('SP007', 'Gậy chụp ảnh Selfie Bluetooth', 156000, 15, NULL), -- Chưa phân loại danh mục (danh_muc_id IS NULL)
		('SP008', 'Giá đỡ iPad/điện thoại Goojodoq BD3052', 69000, 0, 3); -- Sản phẩm so_luong = 0
		-- Không có sản phẩm nào thuộc danh mục "Thiết bị âm thanh" -- 
        
INSERT INTO KhachHang (ho_ten, tuoi, so_dien_thoai, email, cccd) 
VALUES  ('Nguyễn Quốc Trường', 19, 0111112222, 'nguyenquoctruong12@gmail.com',001204221003),
		('Nguyễn Tiến Trung', 36 , 0888899990, 'nguyentientrung36@gmail.com',002409021000),
        ('Nguyễn Nam Bắc', 18, 0123456789, 'dongtayimbac@gmail.com',003414400646),
        ('Nguyễn Đông Tây', 56, 0183867168, 'nguyendongtay00@gmail.com',001006150921),
        ('Nguyễn Gió Nam', 70, 0888899999, NULL ,001911120236); -- Khách hàng chưa nhập Email
		
INSERT INTO DonHang (ma_don, khach_hang_id) -- Ngày và Trạng thái sẽ để hết theo DeFault
VALUES 	('MD001',1),
		('MD002',2),
        ('MD003',3),
        ('MD004',4),
        ('MD005',5);
		
INSERT INTO ChiTietDonHang (don_hang_id, san_pham_id, so_luong, don_gia)
VALUES 	(1, 1, 1, 18800000),
		(2, 2, 2, 43000000),
        (3, 3, 3, 74700000),
        (4, 5, 6, 14700000),
        (5, 5, 2, 4900000);

-------------- UPDATE ------------- 
START TRANSACTION;
UPDATE SanPham SET gia_ban = gia_ban * 1.1
WHERE danh_muc_id = 1;
COMMIT;
SELECT * FROM SanPham WHERE danh_muc_id = 1;

START TRANSACTION;
UPDATE DonHang SET trang_thai_don = 'Da_Giao'
WHERE ma_don = 'MD001';
SELECT * FROM DonHang WHERE ma_don = 'MD001';
COMMIT;

-------------- DELETE ------------- 
SET SQL_SAFE_UPDATES = 0; 
START TRANSACTION;
DELETE FROM SanPham WHERE so_luong_kho = 0;
SELECT * FROM SanPham;
COMMIT;
SET SQL_SAFE_UPDATES = 1;

-- =====================================================================
			   -- TRUY VẤN CƠ BẢN & MỆNH ĐỀ LỌC (SELECT)
-- =====================================================================

-------------- Lọc chuỗi & Khoảng giá trị (LIKE & BETWEEN) ------------- 
SELECT * FROM SanPham 
WHERE ten_sp = ('%Iphone' OR '%Samsung%')
AND gia_ban BETWEEN 10000000 AND 35000000;

-------------- Tập hợp & Giá trị NULL (IN & IS NULL)  ------------- 
SELECT * FROM KhachHang
WHERE email IS NULL
OR tuoi IN (18, 20, 25, 30);

-------------- Sắp xếp & Giới hạn (ORDER BY & LIMIT)  ------------- 
SELECT ten_sp AS 'Tên sản phẩm', gia_ban AS 'Giá'
FROM SanPham WHERE so_luong_kho > 0
ORDER BY gia_ban DESC LIMIT 3;

-------------- Gom nhóm & Điều kiện nhóm (GROUP BY & HAVING)  ------------- 
SELECT don_hang_id AS 'Mã đơn hàng', so_luong AS 'Số lượng đơn hàng đã đặt' 
FROM ChiTietDonHang
GROUP BY don_hang_id, so_luong HAVING so_luong >= 2;

-- =====================================================================
			   -- TRUY VẤN NÂNG CAO VỚI BỘ 8 PHÉP JOIN
-- =====================================================================

-------------- INNER JOIN  ------------- 
SELECT 
sp.id AS 'STT',
sp.ten_sp AS 'Sản phẩm',
dm.ten_danh_muc AS 'Danh mục'
FROM DanhMuc dm JOIN SanPham sp
ON sp.danh_muc_id = dm.id
WHERE sp.danh_muc_id IS NOT NULL;

-------------- LEFT JOIN  ------------- 
SELECT 
sp.id AS 'STT',
sp.ten_sp AS 'Sản phẩm',
dm.ten_danh_muc AS 'Danh mục'
FROM DanhMuc dm LEFT JOIN SanPham sp
ON sp.danh_muc_id = dm.id;

-------------- RIGHT JOIN  ------------- 
SELECT 
sp.id AS 'STT',
sp.ten_sp AS 'Sản phẩm',
dm.ten_danh_muc AS 'Danh mục'
FROM DanhMuc dm RIGHT JOIN SanPham sp
ON sp.danh_muc_id = dm.id;

--------------  LEFT EXCLUDING JOIN  ------------- 
SELECT 
sp.id AS 'STT',
sp.ten_sp AS 'Sản phẩm',
dm.ten_danh_muc AS 'Danh mục'
FROM DanhMuc dm LEFT JOIN SanPham sp
ON sp.danh_muc_id = dm.id
WHERE danh_muc_id IS NULL;

--------------  RIGHT EXCLUDING JOIN  ------------- 
SELECT 
sp.id AS 'STT',
sp.ten_sp AS 'Sản phẩm',
dm.ten_danh_muc AS 'Danh mục'
FROM DanhMuc dm RIGHT JOIN SanPham sp
ON sp.danh_muc_id = dm.id
WHERE danh_muc_id IS NULL;

-------------- FULL OUTER JOIN  ------------- 
SELECT kh.ho_ten AS 'Họ tên', dh.ma_don AS 'Mã đơn hàng'
FROM KhachHang kh LEFT JOIN DonHang dh
ON kh.id = dh.khach_hang_id
UNION ALL
SELECT kh.ho_ten AS 'Họ tên', dh.ma_don AS 'Mã đơn hàng' 
FROM KhachHang kh RIGHT JOIN DonHang dh
ON kh.id = dh.khach_hang_id
WHERE kh.id IS NULL;

-------------- FULL EXCLUDING JOIN  ------------- 
INSERT INTO KhachHang (ho_ten, tuoi, so_dien_thoai, email, cccd) 
VALUES  ('Nguyễn Văn A', 21, 0987654321, 'nguyenvana12@gmail.com',002140220130);

ALTER TABLE DonHang MODIFY khach_hang_id INT NULL;

INSERT INTO DonHang (ma_don, khach_hang_id) 
VALUES 	('MD006',NULL);

SELECT kh.ho_ten AS 'Họ tên', dh.ma_don AS 'Mã đơn hàng'
FROM KhachHang kh LEFT JOIN DonHang dh
ON kh.id = dh.khach_hang_id
WHERE dh.khach_hang_id IS NULL
UNION ALL
SELECT kh.ho_ten AS 'Họ tên', dh.ma_don AS 'Mã đơn hàng' 
FROM KhachHang kh RIGHT JOIN DonHang dh
ON kh.id = dh.khach_hang_id
WHERE kh.id IS NULL;

-------------- CROSS JOIN  ------------- 
SELECT dm.ten_danh_muc AS 'Danh mục',
	   dh.trang_thai_don AS 'Trạng thái'
FROM DanhMuc dm 
CROSS JOIN DonHang dh;

-- =====================================================================
			   -- BẢO TRÌ DỮ LIỆU & PHÂN BIỆT ĐẶC TÍNH
-- =====================================================================

-------------- TRUNCATE TABLE -------------
TRUNCATE TABLE ChiTietDonHang;
SELECT * FROM ChiTietDonHang;

-- ========================================================
					-- ROLLBACK 
-- DELETE có thể khôi phục lại được nếu được bọc TRANSACTION và chưa COMMIT
-- TRUNCACTE không thể khôi phục lại vì câu lệnh sẽ COMMIT ngay sau khi chạy
-- DROP cũng không thể khôi phục vì bảng sẽ biến mất hoàn toàn  
-- ========================================================

-- ========================================================
					-- AUTO_INCREMENT 
-- DELETE -> ID sẽ tiếp tục từ dòng bị xóa 
-- TRUNCACTE sẽ đặt lại ID từ con số 1
-- DROP vì bảng sẽ biến mất hoàn toàn nên khả năng tự động tăng cũng biến mất 
-- ========================================================



