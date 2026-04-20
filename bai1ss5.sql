-- Nguyên nhân:
-- Bởi vì độ ưu tiên trong câu lệnh SELECT điều kiện AND có độ ưu tiên lớn hơn điều kiện OR nên khi viết lệnh như trong mẫu thì SQL chỉ lọc ra dữ liệu 
-- nhà hàng ở quận 1 và nhà hàng ở quận 3 có rating trên 4. Để fix lại vấn đề ấy chúng ta cần đưa điều kiện OR vào trong ngoặc đơn khi đó câu lệnh SELECT
-- sẽ lọc ra dữ liệu nhà hàng ở quân 1 và quận 3 sau đó mới kết hợp với điều kiện sẽ cho ra kết quả nhà hàng ở quận 1 và quận 3 có rating trên 4

CREATE TABLE restaurants (
    restaurant_id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_name VARCHAR(100) NOT NULL,
    address VARCHAR(255) NOT NULL,
    district VARCHAR(50) NOT NULL,
    rating INT CHECK (rating BETWEEN 1 AND 5)
);

INSERT INTO restaurants (restaurant_name, address, district, rating) 
VALUES
('Nhà hàng Ngon', '160 Pasteur', 'Quận 1', 5),
('Hải sản Hàng Dương', '32 Ngô Đức Kế', 'Quận 1', 5),
('Vietnam House', '93 Đồng Khởi', 'Quận 1', 5),
('Mandarine Restaurant', '11 Ngô Văn Năm', 'Quận 1', 5),
('Pizza 4Ps', '8 Thủ Khoa Huân', 'Quận 1', 4),
('Cơm Tấm Cali', '187 Nguyễn Thái Học', 'Quận 1', 4),
('Lẩu Haidilao', 'Bitexco Tower', 'Quận 1', 4),
('Bún Bò Huế Đông Ba', '110A Nguyễn Du', 'Quận 1', 4),
('Quán Cơm Văn Phòng', '45 Lý Tự Trọng', 'Quận 1', 3),
('Phở 24', '5 Nguyễn Huệ', 'Quận 1', 3),
('Cục Gạch Quán', '10 Đặng Tất', 'Quận 3', 5),
('Nhà hàng Việt Phố', 'Lê Quý Đôn', 'Quận 3', 5),
('Cơm Niêu Sài Gòn', '59 Hồ Xuân Hương', 'Quận 3', 4),
('Nhà hàng Quê Nhà', '28 Phạm Ngọc Thạch', 'Quận 3', 4),
('Bánh Xèo 46A', '46A Đinh Công Tráng', 'Quận 3', 3),
('Bún Riêu Cô Ba', '12 Võ Văn Tần', 'Quận 3', 3),
('Quán Ăn Bình Dân', '78 Nguyễn Thông', 'Quận 3', 2), 
('Quán Lẩu Sinh Viên', '90 Cách Mạng Tháng 8', 'Quận 3', 2),
('Quán Ăn Vỉa Hè', '15 Trần Văn Đang', 'Quận 3', 1),
('Quán Cơm Giá Rẻ', '22 Lý Chính Thắng', 'Quận 3', 1);

-- Câu lệnh truy vấn nhà hàng có rating trên 4.0
SELECT restaurant_name, address, district, rating
FROM restaurants
WHERE (district = 'Quận 1' OR district = 'Quận 3') AND rating > 4; 