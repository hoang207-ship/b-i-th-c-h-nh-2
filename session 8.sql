CREATE DATABASE btvn_ss8;
use btvn_ss8;

-- bai 1 --------------------------------------------------------------------------------------------------------
create table Products (
product_id INT primary key,
product_name VARCHAR(50),
price DECIMAL (2,2), 
stock_quantity INT
);

create table Customers (
customer_id INT Primary key,
customer_name vARCHAR (40),
city VARCHAR(30) 
); 

create table orders (
order_id INT primary key,
customer_id INT,
orders_date DATE,
total_amount DECIMAL (2,2)
);

select count(*) AS total_products
from products;
select sum(total_amount) AS total_revenue
from oder;
select avg (price) AS average_price
from products;
SELECT MAX(total_amount) AS max_order_amount
FROM Orders;
SELECT MIN(total_amount) AS min_order_amount
FROM Orders;
SELECT COUNT(*) AS hanoi_customers_count
FROM Customers
WHERE city = 'Hanoi';

-- bai 2-------------------------------------------------------------------------------------------------------
create table Employess (
employee_id INT primary key,
full_name VARCHAR (30),
department VARCHAR(30),
salary DECIMAL(10,2),
hire_date DATE
);
SELECT COUNT(*) AS number_of_employees
FROM Employees;
SELECT SUM(salary) AS total_monthly_salary
FROM Employees;
SELECT AVG(salary) AS average_salary
FROM Employees;
SELECT MAX(salary) AS highest_salary
FROM Employees;
SELECT MIN(salary) AS lowest_salary
FROM Employees;
SELECT MIN(hire_date) AS earliest_hire_date
FROM Employees;
SELECT SUM(salary) AS it_department_salary
FROM Employees
WHERE department = 'IT';

-- bai 3----------------------------------------------------------------------------
create table book (
book_id INT Primary key,
title VARCHAR (10),
author VARCHAR(20),
publication_year INT,
pages INT
);
create table BorrowingRecords (
record_id INT primary key,
book_id INT primary key,
borrow_date DATE 
);
-- Đếm tổng số đầu sách trong thư viện
SELECT COUNT(*) AS total_books
FROM Books;

-- Tổng số trang của toàn bộ sách trong thư viện
SELECT SUM(pages) AS total_pages_in_library
FROM Books;

-- Số trang trung bình của một cuốn sách
SELECT AVG(pages) AS average_pages_per_book
FROM Books;

-- Năm xuất bản của sách cũ nhất
SELECT MIN(publication_year) AS oldest_book_year
FROM Books;

-- Năm xuất bản của sách mới nhất
SELECT MAX(publication_year) AS newest_book_year
FROM Books;

-- Ngày mượn sách đầu tiên được ghi nhận
SELECT MIN(borrow_date) AS first_borrow_date
FROM BorrowingRecords;

-- Đếm số lượng sách xuất bản sau năm 2000
SELECT COUNT(*) AS books_after_2000
FROM Books
WHERE publication_year > 2000;

-- bai 4----------------------------------------------------
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(255),
    category VARCHAR(100),
    price DECIMAL(10, 2)
);
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10, 2)
);
-- 1. Đếm số lượng sản phẩm trong mỗi danh mục
SELECT category, COUNT(*) AS number_of_products
FROM Products
GROUP BY category;

-- 2. Tính tổng doanh thu cho mỗi khách hàng
SELECT customer_id, SUM(total_amount) AS total_spent
FROM Orders
GROUP BY customer_id;

-- 3. Thống kê theo danh mục sản phẩm: số lượng, giá trung bình, cao nhất, thấp nhất
SELECT category,
       COUNT(*) AS product_count,
       AVG(price) AS avg_price,
       MAX(price) AS max_price,
       MIN(price) AS min_price
FROM Products
GROUP BY category;

-- 4. Tìm khách hàng có tổng chi tiêu lớn hơn 1000
SELECT customer_id, SUM(total_amount) AS total_spent
FROM Orders
GROUP BY customer_id
HAVING SUM(total_amount) > 1000;

-- 5. Liệt kê danh mục có nhiều hơn 5 sản phẩm
SELECT category, COUNT(*) AS product_count
FROM Products
GROUP BY category
HAVING COUNT(*) > 5;

-- 6. Tìm 3 khách hàng có tổng chi tiêu cao nhất
SELECT customer_id, SUM(total_amount) AS total_spent
FROM Orders
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 3;

-- bai 5 -----------------------------------------------------------------

CREATE TABLE Sales (
    transaction_id INT PRIMARY KEY,
    transaction_date DATE,
    customer_id INT,
    total_amount DECIMAL(10, 2)
);
INSERT INTO Sales (transaction_id, transaction_date, customer_id, total_amount) VALUES
(101, '2023-10-02', 21, 75000.00),
(102, '2023-10-02', 35, 120000.00),
(103, '2023-10-03', 42, 350000.00),
(104, '2023-10-05', 21, 55000.00),
(105, '2023-10-07', 50, 210000.00),
(106, '2023-10-10', 35, 85000.00),
(107, '2023-10-11', 61, 450000.00),
(108, '2023-10-15', 21, 150000.00),
(109, '2023-10-18', 73, 95000.00),
(110, '2023-10-20', 42, 25000.00),
(111, '2023-10-22', 50, 320000.00),
(112, '2023-10-25', 21, 110000.00),
(113, '2023-10-27', 88, 180000.00),
(114, '2023-10-29', 35, 65000.00),
(115, '2023-10-30', 91, 295000.00);

SELECT SUM(total_amount) AS total_revenue
FROM Sales;
SELECT COUNT(*) AS total_transactions
FROM Sales;
SELECT AVG(total_amount) AS average_transaction_value
FROM Sales;
SELECT MAX(total_amount) AS highest_transaction_value
FROM Sales;
SELECT MIN(total_amount) AS lowest_transaction_value
FROM Sales;
SELECT MIN(transaction_date) AS first_transaction_date
FROM Sales;
SELECT MAX(transaction_date) AS last_transaction_date
FROM Sales;

-- bai 6 ----------------------------------------------------------------------
CREATE TABLE DangKyGoi (
    ma_dang_ky INT PRIMARY KEY,
    ma_khach_hang INT,
    ten_goi VARCHAR(50), -- 'Cơ Bản', 'Tiêu Chuẩn', 'Cao Cấp'
    phi_hang_thang DECIMAL(10, 2),
    ngay_bat_dau DATE
);

INSERT INTO DangKyGoi (ma_dang_ky, ma_khach_hang, ten_goi, phi_hang_thang, ngay_bat_dau) VALUES
(1, 101, 'Cơ Bản', 99000.00, '2022-01-15'),
(2, 102, 'Cao Cấp', 259000.00, '2021-06-20'),
(3, 103, 'Tiêu Chuẩn', 179000.00, '2023-03-10'),
(4, 101, 'Tiêu Chuẩn', 179000.00, '2023-05-20'),
(5, 104, 'Cao Cấp', 259000.00, '2021-11-01'),
(6, 102, 'Tiêu Chuẩn', 179000.00, '2023-01-30'),
(7, 105, 'Cơ Bản', 99000.00, '2023-08-12'),
(8, 104, 'Cao Cấp', 259000.00, '2022-11-01'),
(9, 102, 'Cơ Bản', 99000.00, '2023-09-05'),
(10, 104, 'Tiêu Chuẩn', 179000.00, '2023-02-15'),
(11, 101, 'Cao Cấp', 259000.00, '2023-10-01');

-- Nhiệm vụ 1: Phân tích Tổng quan theo Gói Dịch vụ
SELECT 
    ten_goi,
    COUNT(*) AS so_luot_dang_ky,
    SUM(phi_hang_thang) AS tong_doanh_thu
FROM DangKyGoi
GROUP BY ten_goi;

-- Nhiệm vụ 2: Xây dựng Hồ sơ Khách hàng "VIP"
SELECT 
    ma_khach_hang,
    SUM(phi_hang_thang) AS tong_chi_tieu,
    COUNT(*) AS so_goi_da_mua,
    MIN(ngay_bat_dau) AS ngay_tham_gia_dau_tien
FROM DangKyGoi
GROUP BY ma_khach_hang;

-- bai 7 ----------------------------------------------------------------------------

CREATE TABLE ChiTietDonHang (
    ma_chi_tiet INT PRIMARY KEY,
    ma_don_hang INT,
    ten_san_pham VARCHAR(100),
    so_luong INT,
    don_gia DECIMAL(10, 2),
    thanh_tien DECIMAL(10, 2)
);

INSERT INTO ChiTietDonHang (ma_chi_tiet, ma_don_hang, ten_san_pham, so_luong, don_gia, thanh_tien) VALUES
(1, 1001, 'Cà Phê Sữa', 2, 29000.00, 58000.00),
(2, 1001, 'Bạc Xỉu', 1, 35000.00, 35000.00),
(3, 1002, 'Trà Đào Cam Sả', 1, 45000.00, 45000.00),
(4, 1003, 'Cà Phê Sữa', 1, 29000.00, 29000.00),
(5, 1004, 'Trà Sữa Trân Châu Đường Đen', 2, 55000.00, 110000.00),
(6, 1005, 'Bạc Xỉu', 1, 35000.00, 35000.00),
(7, 1006, 'Cà Phê Sữa', 3, 29000.00, 87000.00),
(8, 1006, 'Trà Chanh Gừng Mật Ong', 1, 42000.00, 42000.00),
(9, 1007, 'Trà Đào Cam Sả', 2, 45000.00, 90000.00),
(10, 1008, 'Trà Sữa Trân Châu Đường Đen', 1, 55000.00, 55000.00),
(11, 1009, 'Cà Phê Sữa', 1, 29000.00, 29000.00),
(12, 1010, 'Trà Chanh Gừng Mật Ong', 1, 42000.00, 42000.00);

SELECT 
    ten_san_pham,
    SUM(so_luong) AS tong_so_ly_ban,
    SUM(thanh_tien) AS tong_doanh_thu,
    COUNT(DISTINCT ma_don_hang) AS so_don_hang_chua_sp
FROM ChiTietDonHang
GROUP BY ten_san_pham
ORDER BY tong_doanh_thu DESC;

/*
PHÂN LOẠI SẢN PHẨM:

🔹 NGÔI SAO:
1. Cà Phê Sữa – Doanh thu: 203,000 VND | Số đơn hàng: 4
2. Trà Sữa Trân Châu Đường Đen – Doanh thu: 165,000 VND | Số đơn hàng: 2

🔹 CẦN XEM XÉT:
1. Trà Chanh Gừng Mật Ong – Doanh thu: 84,000 VND | Số đơn hàng: 2
2. Trà Đào Cam Sả – Doanh thu: 135,000 VND | Số đơn hàng: 2

🔍 LẬP LUẬN:
- Cà Phê Sữa có tổng doanh thu cao nhất và xuất hiện trong nhiều đơn hàng nhất → sản phẩm chủ lực.
- Trà Sữa Trân Châu Đường Đen có giá cao, ít đơn hàng nhưng doanh thu vẫn cao → tiềm năng lợi nhuận tốt.
- Trà Chanh Gừng Mật Ong và Trà Đào Cam Sả có doanh thu thấp và số đơn hàng ít → cần đánh giá lại.

🎯 ĐỀ XUẤT CHIẾN LƯỢC:
- Với "Cà Phê Sữa": triển khai chương trình "Mua 2 tặng 1" vào khung giờ sáng để tăng lượt mua.
- Với "Trà Chanh Gừng Mật Ong": giảm giá 20% trong tuần đầu tháng tới để thử nghiệm phản hồi khách hàng.
*/

-- bài 8 ---------------------------------------------------------------------


CREATE TABLE ChiTietDonHang (
    ma_chi_tiet INT PRIMARY KEY,
    ma_don_hang INT,
    ten_san_pham VARCHAR(100),
    so_luong INT,
    don_gia DECIMAL(10, 2),
    thanh_tien DECIMAL(10, 2)
);

INSERT INTO ChiTietDonHang (ma_chi_tiet, ma_don_hang, ten_san_pham, so_luong, don_gia, thanh_tien) VALUES
(1, 1001, 'Cà Phê Sữa', 2, 29000.00, 58000.00),
(2, 1001, 'Bạc Xỉu', 1, 35000.00, 35000.00),
(3, 1002, 'Trà Đào Cam Sả', 1, 45000.00, 45000.00),
(4, 1003, 'Cà Phê Sữa', 1, 29000.00, 29000.00),
(5, 1004, 'Trà Sữa Trân Châu Đường Đen', 2, 55000.00, 110000.00),
(6, 1005, 'Bạc Xỉu', 1, 35000.00, 35000.00),
(7, 1006, 'Cà Phê Sữa', 3, 29000.00, 87000.00),
(8, 1006, 'Trà Chanh Gừng Mật Ong', 1, 42000.00, 42000.00),
(9, 1007, 'Trà Đào Cam Sả', 2, 45000.00, 90000.00),
(10, 1008, 'Trà Sữa Trân Châu Đường Đen', 1, 55000.00, 55000.00),
(11, 1009, 'Cà Phê Sữa', 1, 29000.00, 29000.00),
(12, 1010, 'Trà Chanh Gừng Mật Ong', 1, 42000.00, 42000.00);

-- NHIỆM VỤ 1: BÁO CÁO HIỆU SUẤT SẢN PHẨM
SELECT 
    ten_san_pham,
    SUM(so_luong) AS tong_so_ly_ban,
    SUM(thanh_tien) AS tong_doanh_thu,
    COUNT(DISTINCT ma_don_hang) AS so_don_hang_chua_sp
FROM ChiTietDonHang
GROUP BY ten_san_pham
ORDER BY tong_doanh_thu DESC;

-- NHIỆM VỤ 2: PHÂN TÍCH VÀ ĐỀ XUẤT CHIẾN LƯỢC
/*
📊 PHÂN LOẠI SẢN PHẨM:

🔹 NGÔI SAO:
1. Cà Phê Sữa – Tổng doanh thu: 203,000 VND | Số đơn hàng: 4
2. Trà Sữa Trân Châu Đường Đen – Tổng doanh thu: 165,000 VND | Số đơn hàng: 2

🔹 CẦN XEM XÉT:
1. Trà Chanh Gừng Mật Ong – Tổng doanh thu: 84,000 VND | Số đơn hàng: 2
2. Trà Đào Cam Sả – Tổng doanh thu: 135,000 VND | Số đơn hàng: 2

📌 LẬP LUẬN:
- Cà Phê Sữa có tổng doanh thu cao nhất và xuất hiện trong nhiều đơn hàng nhất → là sản phẩm chủ lực, được ưa chuộng rộng rãi.
- Trà Sữa Trân Châu Đường Đen có giá bán cao, dù số đơn hàng ít nhưng vẫn mang lại doanh thu lớn → tiềm năng lợi nhuận cao.

- Trà Chanh Gừng Mật Ong và Trà Đào Cam Sả có doanh thu thấp hơn và số đơn hàng ít → cần đánh giá lại hiệu quả kinh doanh.

🎯 ĐỀ XUẤT CHIẾN LƯỢC:
- Với "Cà Phê Sữa": triển khai chương trình khuyến mãi "Mua 2 tặng 1" vào khung giờ sáng để tăng lượt mua và giữ chân khách quen.
- Với "Trà Chanh Gừng Mật Ong": giảm giá dùng thử 20% trong tuần đầu tháng tới để kiểm tra phản hồi khách hàng và cải thiện doanh số.
*/