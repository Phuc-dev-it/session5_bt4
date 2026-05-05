create database session5_bt4_db;

use session5_bt4_db;

-- Đề xuất Đa giải pháp:
-- Giải pháp 1: Sử dụng liên tiếp các toán tử = kết hợp với logic OR.
-- Giải pháp 2: Sử dụng toán tử tập hợp IN (...).
-- Bảng so sánh: Lập bảng so sánh Ưu điểm/Nhược điểm của 2 cách viết trên (Dựa trên 3 tiêu chí: Mức độ code sạch, Khả năng mở rộng nếu sau này sếp muốn lọc 20 nguyên nhân, và Hiệu năng biên dịch của SQL Engine).
-- Giải pháp 1: = kết hợp OR
-- Dài dòng, lặp lại nhiều lần cùng một cột → khó đọc khi danh sách lớn
-- khả năng mở rộng Kém → nếu tăng lên 10–20 nguyên nhân thì câu query rất dài và khó maintain
-- hiệu năng Tương đương trong trường hợp ít điều kiện, nhưng có thể kém tối ưu khi nhiều

-- Giải pháp 2: IN (...)
-- Ngắn gọn, dễ đọc, rõ ràng ý nghĩa (lọc theo tập giá trị)
-- khả năng mở rộng Rất tốt → chỉ cần thêm giá trị vào danh sách trong IN
-- hiệu năng Tối ưu hơn hoặc tương đương → SQL Engine dễ tối ưu dạng tập hợp hơn

-- vậy giải pháp tốt nhất là sử dụng IN 

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(255) NOT NULL,
    phone VARCHAR(15) NOT NULL,
    address VARCHAR(255) NOT NULL,
    order_status ENUM('SUCCESS','FAILED') NOT NULL,
    failure_reason ENUM('KHACH_HUY','QUAN_DONG_CUA','KHONG_CO_TAI_XE','BOM_HANG'),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT ck_order_status CHECK (
        (order_status = 'FAILED' AND failure_reason IS NOT NULL)
        OR
        (order_status = 'SUCCESS' AND failure_reason IS NULL)
    )
);

select * from orders
where failure_reason in ('KHACH_HUY','QUAN_DONG_CUA','KHONG_CO_TAI_XE','BOM_HANG');



