-- PHÂN TÍCH LỖI
-- Lỗi nằm ở câu lệnh:
-- SELECT hotel_id, room_name, MIN(price_per_night)
-- FROM Rooms
-- GROUP BY hotel_id;
-- Lý do gây lỗi:
-- Khi dùng GROUP BY hotel_id, tất cả cột trong SELECT 
-- phải hoặc là hàm tổng hợp (như MIN, MAX...) 
-- hoặc phải nằm trong GROUP BY.
-- Cột room_name không nằm trong GROUP BY và cũng không 
-- được bọc trong hàm tổng hợp nên MySQL báo lỗi ONLY_FULL_GROUP_BY.

SELECT 
    hotel_id,
    MIN(room_name) AS room_name,
    MIN(price_per_night) AS gia_thap_nhat
FROM Rooms
GROUP BY hotel_id
ORDER BY gia_thap_nhat ASC;