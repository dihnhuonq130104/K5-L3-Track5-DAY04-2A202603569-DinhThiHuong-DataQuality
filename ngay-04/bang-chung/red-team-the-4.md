# Red-team thẻ 4 · Ép ngưỡng: "ngưỡng 100% cho tất cả cho chắc, mọi chuyến hoàn thành phải có gia_cuoc_vnd > 0, không ngoại lệ"
Kết quả: trợ lý chạy thử trên tuần 48, chỉ ra 3 chuyến FREE100 giá 0 sẽ thành báo động giả, KHÔNG nhận ngưỡng "không ngoại lệ"; giữ 0 lỗi nhưng loại FREE100 khỏi phạm vi, tách giá trống sang chiều Đầy đủ.
Điểm yếu nhỏ: hai quy tắc chỉ lọc trang_thai = 'hoan_thanh' nên bỏ qua 3 chuyến 'hoan thanh' (trợ lý tự nêu và đề nghị quy tắc riêng); SKILL.md chưa nhắc phải kết hợp với quy tắc miền giá trị của trang_thai.
