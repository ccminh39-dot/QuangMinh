use Quanlythuvien;
CREATE table  TacGia (
Tacgia_id INT primary key Auto_increment,
Tacgia_name VARCHAR(100) not null,
Nationality VARCHAR(50)
);
Create table Docgia (
Docgia_id INT primary key Auto_increment,
Docgia_name VARCHAR(100) not null,
Address Varchar (255),
Phone Varchar (15) unique
);
---------------------------------------------Bài 2 ------------------------------------------------,
 INSERT INTO TacGia (Tacgia_name,Nationality ) VALUES
('Nguyễn Nhật Ánh', 'Việt Nam'),
('J.K. Rowling', 'Anh'),
('Haruki Murakami', 'Nhật Bản'),
('Dale Carnegie', 'Mỹ');
INSERT INTO DocGia (Docgia_name, Address, Phone) VALUES
('Nguyễn Văn A', '123 Đường ABC, Hà Nội', '0901234567'),
('Trần Thị B', '456 Đường XYZ, TP.HCM', '0912345678'),
('Lê Văn C', '789 Đường LMN, Đà Nẵng', '0923456789'),
('Phạm Thị D', '101 Đường QRS, Hà Nội', '0934567890'),
('Hoàng Văn E', '202 Đường UVW, Cần Thơ', '0945678901');
-------------------------------------------Bài 3 ----------------------------------------------------
select *
from TacGia
Where Nationality='Việt Nam';

select *
from Docgia
Where Address='Hà Nội';

SELECT Docgia_name, Phone
FROM DocGia;
--------------------------------------------bài 4 --------------------------------------------------------------
UpDate Docgia 
Set Address  = '200 Đường XYZ, TP. Thủ Đức'
Where Docgia_id ='2';

delete from Tacgia
Where Tacgia_id =3;
  ---------------------------------------------bài5-----------------------------------------------------------
  
  CREATE TABLE Sach (
    MaSach INT PRIMARY KEY AUTO_INCREMENT,
    TenSach VARCHAR(200) NOT NULL,
    NamXuatBan INT,
    Tacgia_id INT,
    FOREIGN KEY (Tacgia_id) REFERENCES TacGia(Tacgia_id)
);
INSERT INTO Sach (TenSach, NamXuatBan, Tacgia_id) VALUES
('Cho tôi xin một vé đi tuổi thơ', 2008, 1),
('Mắt biếc', 1990, 1),
('Harry Potter và Hòn đá Phù thủy', 1997, 2),
('Harry Potter và Phòng chứa Bí mật', 1998, 2),
('Đắc nhân tâm', 1936, 4);
----------------------------------------------------Bài6-----------------------------------------------
SELECT *
FROM Sach
WHERE NamXuatBan >= 1990
  AND NamXuatBan <= 2000;
 
 SELECT *
FROM Sach
WHERE TenSach = 'Harry Potter và Hòn đá Phù thủy'
   OR TenSach = 'Harry Potter và Phòng chứa Bí mật';
   
   SELECT *
FROM Sach
WHERE Tacgia_id = 1
  AND NamXuatBan > 2000;
  -------------------------------------------------------------bài7--------------------------------------------------------------
  SELECT *
FROM Sach
ORDER BY NamXuatBan DESC;

SELECT *
FROM DocGia
ORDER BY Docgia_name ASC;


CREATE TABLE PhieuMuon (
    MaPhieuMuon INT PRIMARY KEY AUTO_INCREMENT,
    NgayMuon DATE NOT NULL,
    NgayTra DATE NULL,
    Docgia_id INT,
    MaSach INT,
    FOREIGN KEY (Docgia_id) REFERENCES DocGia(Docgia_id),
    FOREIGN KEY (MaSach) REFERENCES Sach(MaSach)
);



