/* 1. Bảo vệ quan điểm: Cơ chế 'Short-circuit' của EXISTS

Dưới góc độ quản lý hệ thống 5 triệu users, giải pháp của bạn B (dùng NOT EXISTS) chiến thắng nhờ nguyên lý sau:

Cơ chế Short-circuit (Dừng sớm): Với EXISTS, ngay khi hệ thống tìm thấy bản ghi thanh toán đầu tiên của học viên trong bảng Payments, nó sẽ lập tức dừng quét (Short-circuit) và kết luận luôn. Nó không tốn công duyệt tiếp xem người đó mua bao nhiêu khóa nữa, giúp tiết kiệm tối đa CPU và thời gian xử lý.

Tránh điểm yếu của NOT IN: Nếu dùng NOT IN (cách của bạn A), hệ thống bắt buộc phải đọc và nạp toàn bộ hàng triệu ID thanh toán vào bộ nhớ (RAM) để so sánh. Việc này cực kỳ nặng máy, chậm chạp và dễ gây lỗi logic nếu dữ liệu có chứa NULL.
*/
SELECT 
    s.email
FROM 
    Students s
WHERE NOT EXISTS (
    SELECT 1 
    FROM Payments p 
    WHERE p.student_id = s.id 
      AND p.payment_date >= '2024-01-01' 
      AND p.payment_date <= '2024-12-31'
);