CREATE DATABASE FaceBook_DB;
USE FaceBook_DB;

CREATE TABLE Nationals (
	National_id INT AUTO_INCREMENT PRIMARY KEY, 
    National_Name VARCHAR (50) NOT NULL, 
    Language_Main VARCHAR (50) NOT NULL 
);

CREATE TABLE Office (
	Office_id INT AUTO_INCREMENT PRIMARY KEY, 
    Street_Address VARCHAR (50) NOT NULL, 
    National_id INT,
    
    FOREIGN KEY (National_id) REFERENCES Nationals (National_id)
);

CREATE TABLE Staff (
	Staff_id INT AUTO_INCREMENT PRIMARY KEY, 
    First_Name VARCHAR (50) NOT NULL, 
    Last_Name VARCHAR (50) NOT NULL, 
    Email VARCHAR (20) , 
    Office_id INT,
    
    FOREIGN KEY (Office_id) REFERENCES Office (Office_id)
);

INSERT INTO Nationals (National_Name, Language_Main) VALUES
('United States', 'English'),
('United Kingdom', 'English'),
('Vietnam', 'Vietnamese'),
('Japan', 'Japanese'),
('Singapore', 'English'),
('Germany', 'German'),
('France', 'French'),
('South Korea', 'Korean'),
('Australia', 'English'),
('Canada', 'English');

INSERT INTO Office (Street_Address, National_id) VALUES
('1 Hacker Way, Menlo Park, California', 1), 
('10 Brock St, London', 2),                  
('29 Le Duan, District 1, Ho Chi Minh City', 3), 
('Roppongi Hills, Minato, Tokyo', 4),         
('9 Straits View, Marina One, Singapore', 5),
('Sony Center, Kemperplatz, Berlin', 6),     
('6 Rue Menars, Paris', 7),                  
('Teheran-ro, Gangnam-gu, Seoul', 8),        
('Darling Park, Sydney, NSW', 9),            
('Bay St, Toronto, Ontario', 10);            

INSERT INTO Staff (First_Name, Last_Name, Email, Office_id) VALUES
('Mark', 'Zuckerberg', 'mark.zuck@fb.com', 1),      
('John', 'Smith', 'john.smith@fb.com', 2),          
('Đảo', 'Nguyễn Quốc', 'daonq@viettel.com.vn', 3),        
('Kenji', 'Sato', 'kenji.sato@fb.com', 4),          
('Sarah', 'Lee', 'sarah.lee@fb.com', 5),            
('Hans', 'Mueller', 'hans.mueller@fb.com', 6),      
('Pierre', 'Dubois', 'pierre.dubois@fb.com', 7),   
('Ji-won', 'Kim', 'jiwon.kim@fb.com', 8),          
('David', 'Warner', 'david.warner@fb.com', 9),      
('Emily', 'Clark', 'emily.clark@fb.com', 10);       

-------------- Ques 3 ------------- 
SELECT * FROM Staff s 
JOIN Office o ON s.Office_id = o.Office_id
JOIN Nationals n ON o.National_id = n.National_id
WHERE n.National_Name = 'VietNam';

-------------- Ques 4 ------------- 
SELECT Staff_id AS 'ID', 
CONCAT( s.First_Name, '' , s.Last_name) AS 'Full Name', 
Email,
n.National_Name AS 'National'
FROM Staff s
LEFT JOIN Office o ON s.Office_id = o.Office_id
LEFT JOIN Nationals n ON o.National_id = n.National_id;

-------------- Ques 5 ------------- 
SELECT National_Name AS 'National' FROM Nationals n
JOIN Office o ON n.National_id = o.National_id
JOIN Staff s ON s.Office_id = o.Office_id
WHERE Email = 'daonq@viettel.com.vn';

-------------- Ques 6 ------------- 
INSERT INTO Nationals (National_Name, Language_Main) VALUES
('Italy', 'Italian');
SELECT National_Name AS 'Tên quốc gia'
FROM Nationals n
LEFT JOIN Office o ON o.National_id = n.National_id
LEFT JOIN Staff s ON s.Office_id = o.Office_id
WHERE Staff_id IS NULL;

-------------- Ques 7 ------------- 
SELECT COUNT(National_id) AS 'Số quốc gia sử dụng Tiếng Anh'
FROM Nationals
WHERE Language_Main = 'English';

-------------- Ques 8 ------------- 
INSERT INTO Staff (First_Name, Last_Name, Email, Office_id) VALUES
('Nanomotruc', 'Trum', 'Superidol@gmail.com',10);
SELECT * FROM Staff
WHERE First_Name LIKE 'N________C';

-------------- Ques 9 ------------- 
INSERT INTO Staff (First_Name, Last_Name, Email, Office_id) VALUES
('Trung Trung Trung', 'Sahur', 'trungsahur@gmail.com',NULL);
SELECT * FROM Staff
WHERE Office_id IS NULL;

-------------- Ques 10 ------------- 
SET SQL_SAFE_UPDATES = 0;
START TRANSACTION;
DELETE FROM Staff
WHERE Staff_id = 9;
SELECT * FROM Staff WHERE Staff_id = 9;
COMMIT;
SET SQL_SAFE_UPDATES = 1;

