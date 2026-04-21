CREATE DATABASE TravelDB;
USE TravelDB;

CREATE TABLE Bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    city VARCHAR(100),
    total_price DECIMAL(10, 2),
    status VARCHAR(50)
);

INSERT INTO Bookings (city, total_price, status) VALUES
('Hanoi', 500000, 'COMPLETED'),
('Hanoi', 300000, 'COMPLETED'),
('Saigon', 1200000, 'COMPLETED'),
('Danang', 0, 'COMPLETED'),
('Hanoi', 200000, 'CANCELLED'),
('Saigon', 800000, 'COMPLETED');

-- Code đã sửa 
SELECT city , SUM(total_price) AS revenue 
FROM Bookings 
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;
-- Đoạn code bị Data Engine từ chối vì total_price được tổng hợp từ hàm SUM nên không thể cho vào WHERE mà phải dùng HAVING 