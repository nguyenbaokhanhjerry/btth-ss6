-- Data Flow & Grouping
-- JOIN: Users -> Bookings → Hotels
-- GROUP BY: user_id + star_rating
-- -> đảm bảo 1 user có thể xuất hiện nhiều dòng

-- Chống bẫy dữ liệu
-- total_price âm là dữ liệu rác -> loại ngay từ WHERE
-- vì WHERE chạy trước GROUP BY -> giảm dữ liệu cần xử lý

INSERT INTO Users (user_id, user_name) VALUES
(1, 'An'),
(2, 'Bình'),
(3, 'Cường');

INSERT INTO Hotels (hotel_id, hotel_name, star_rating) VALUES
(1, 'Hotel A', 5),
(2, 'Hotel B', 4),
(3, 'Hotel C', 3);

INSERT INTO Bookings (booking_id, user_id, hotel_id, total_price, status) VALUES
(1, 1, 1, 30000000, 'COMPLETED'),
(2, 1, 1, 25000000, 'COMPLETED'),
(3, 1, 2, 10000000, 'COMPLETED'),
(4, 2, 1, 60000000, 'COMPLETED'),
(5, 2, 2, 20000000, 'CANCELLED'),
(6, 3, 3, 55000000, 'COMPLETED'),
(7, 3, 3, -2000000, 'COMPLETED');

SELECT 
    u.user_id,
    u.user_name,
    h.star_rating,
    SUM(b.total_price) AS total_spent
FROM Users u
JOIN Bookings b ON u.user_id = b.user_id
JOIN Hotels h ON b.hotel_id = h.hotel_id
WHERE b.status = 'COMPLETED'
  AND b.total_price > 0
GROUP BY u.user_id, u.user_name, h.star_rating
HAVING SUM(b.total_price) > 50000000
ORDER BY h.star_rating DESC, total_spent DESC;