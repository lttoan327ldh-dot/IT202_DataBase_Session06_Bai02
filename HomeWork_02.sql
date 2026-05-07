-- 1 . Phân tích kiến trúc: Tại sao room_name vi phạm quy tắc toán học của GROUP BY?
-- Lỗi ONLY_FULL_GROUP_BY xuất hiện vì một nguyên tắc logic đơn giản: Tính không xác định (Indeterminacy).
-- Bản chất của GROUP BY: Khi bạn GROUP BY hotel_id, Database Engine sẽ gom tất cả các dòng có cùng ID khách sạn vào một "nhóm" duy nhất.
-- Mâu thuẫn: Một khách sạn có thể có nhiều phòng (ví dụ: Phòng Standard, Phòng Deluxe, Phòng Suite) với các mức giá khác nhau.
-- Vi phạm toán học: Hàm MIN(price_per_night) trả về một giá trị duy nhất (giá thấp nhất) cho cả nhóm. Tuy nhiên, nếu bạn yêu cầu thêm cột room_name, Database sẽ rơi vào tình trạng bối rối: "Trong số 3 loại phòng của khách sạn này, tôi nên hiển thị tên phòng nào?".
-- Nếu hiển thị đại một tên phòng, dữ liệu sẽ bị sai lệch logic (ví dụ: hiển thị tên phòng Suite nhưng lại đi kèm với giá của phòng Standard). Vì vậy, MySQL 8.0 chặn hành vi này để đảm bảo tính toàn vẹn của dữ liệu.

-- 2. Thực thi:
SELECT 
    hotel_id, 
    MIN(price_per_night) AS min_price
FROM 
    Rooms
GROUP BY 
    hotel_id;