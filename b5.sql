/*
1. Giair pháp
Dùng CASE WHEN để rẽ nhánh logic (giống if/else)
Dùng trực tiếp trong SELECT để tạo cột ảo Xep_Hang
2.Dùng COALESCE(total_orders, 0)
Nếu NULL -> chuyển thành 0
 *đảm bảo:
Không lỗi so sánh
Không bị xếp sai nhóm
*/
select 
    user_name as ten_khach_hang,
    case
        when total_orders > 500 then 'Kim Cương'
        when total_orders between 100 and 500 then 'Vàng'
        when total_orders is null or total_orders < 100 then 'Bạc'
    end as xep_hang
from users;