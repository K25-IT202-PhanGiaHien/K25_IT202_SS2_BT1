-- Phân tích:
-- Lỗi thoát tài chính: đang dùng DECIMAL(18, 2)  có 2 chữ số thập phân, với tiền Việt Nam ta không dùng dấu lẻ sau dấu phẩy. Việc máy tính tự làm tròn các số lẻ này khi nhân bới hàng triệu đơn hàng sẽ gây ra sự sai lệnh tiền.
-- Lỗi tràn bộ nhớ: 
-- ProductName VARCHAR(255): là quá dài cho các tên sản phẩm rất ngắn gây lãnh phí bộ nhớ đệm.
-- Description TEXT: lưu trữ dữ liệu ở vùng nhớ riêng ( bảng ngoài ), khiến máy chủ phải tốn thêm công sức truy xuất, làm chậm hệ thống.
USE dtb_ss02;
CREATE TABLE PRODUCTS (
	ID INT PRIMARY KEY,
	ProductName VARCHAR(100) NOT NULL,	 
    Price BIGINT NOT NULL, 				
    Description VARCHAR(500) 			
);



