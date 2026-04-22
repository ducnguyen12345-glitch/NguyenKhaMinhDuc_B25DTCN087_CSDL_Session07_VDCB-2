/*
	Derived table là bảng tạm được tạo ra từ một câu truy vấn con trong mệnh đề FROM.
	Nó không phải bảng thật trong database mà chỉ tồn tại trong lúc query chạy.

	SQL bắt buộc phải đặt alias cho derived table vì:
		+ Coi nó như một bảng thật để xử lý tiếp
		+ Tránh nhầm lẫn khi query phức tạp
		+ Giúp hệ quản trị biết gọi bảng tạm đó bằng tên gì
	=>Nếu không đặt alias thì hệ thống không biết tham chiếu tới bảng này nên sẽ báo lỗi.
*/

select sum(total_spent)
from (
	select student_id, sum(amount) as total_spent
	from Payments
	group by student_id
	having sum(amount) > 10000000
) as t;