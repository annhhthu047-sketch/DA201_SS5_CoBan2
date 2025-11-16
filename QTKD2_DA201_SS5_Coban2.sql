CREATE database ss5_coban2;
USE ss5_coban2;
CREATE TABLE Sach (
MaSach  VARCHAR ( 10 ),
    TenSach  VARCHAR ( 255 ),
    TacGia  VARCHAR ( 255 ),
    TheLoai  VARCHAR ( 100 ),
    GiaBan  INT
);
-- Chèn thêm thông tin Sách
INSERT INTO Sach (MaSach, TenSach, TacGia, TheLoai, GiaBan)
VALUE 
( 'SGK01' ,  'Đắc Nhân Tâm' ,  'Dale Carnegie' ,  'Kỹ năng sống' ,  120000 ),
( 'SVK02' ,  'Nhà Giả Kim' ,  'Paulo Coelho' ,  'Văn học' ,  89000 ),
( 'STN03' ,  'Lược Sử Người' ,  'Yuval Noah Harari' ,  'Lịch sử' ,  150000 ),
( 'SKD04' ,  'Tư Duy Nhanh và Chậm' ,  'Daniel Kahneman' ,  'Kinh doanh' ,  99000 );

-- 1. Cập nhật lại giá bán cuốn sách "Tư Duy Nhanh và Chậm" (mã SKD04)
SET SQL_SAFE_UPDATES = 0; 
update Sach 
set GiaBan = 180000
where MaSach = 'SKD04' ;
-- 2. CẬP NHẬT TÁC GIẢ SVK02 
UPDATE Sach
SET TacGia = 'Paulo Coelho'
WHERE MaSach = 'SVK02';
-- XÓA SGK01
DELETE FROM Sach
WHERE MaSach = 'SGK01';
SELECT *
FROM Sach;


 
