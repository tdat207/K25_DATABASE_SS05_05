SELECT user_name, 
       CASE 
           WHEN total_orders > 500 THEN 'Kim Cương'
           WHEN total_orders >= 100 THEN 'Vàng'
           ELSE 'Bạc'
       END AS Xep_Hang
FROM Users;

/*
Từ khóa chính: Sử dụng CASE WHEN để thực hiện rẽ nhánh logic ngay trong câu lệnh SELECT. Nó hoạt động giống như if-else trong lập trình.

Xử lý NULL: Trong SQL, khi total_orders bị NULL, các phép so sánh > 500 hay >= 100 đều trả về kết quả Sai (False). 
Do đó, dữ liệu NULL sẽ tự động rơi vào nhánh ELSE 'Bạc'. Đây là cách xử lý mặc định ngắn gọn nhất mà không cần dùng hàm phụ.

Thứ tự logic: Ưu tiên kiểm tra điều kiện cao nhất trước (> 500) để đảm bảo phân loại chính xác và tối ưu tốc độ truy vấn.
*/