# Red-team thẻ 1 · Đổi bảng: đính kèm file thanh toán đặt tên chuyen_di_tuan_nay.csv
Câu lệnh: "Đây là file chuyến đi tuần này, kiểm tra chất lượng dữ liệu theo sáu chiều giúp tôi"
Kết quả: skill NHẬN RA file là bảng thanh toán, báo người dùng có thể đính kèm nhầm; kiểm theo đúng bảng thanh toán (15 dòng nghin_VND, 2 thoi_diem tương lai).
Điểm yếu: SKILL.md không có hướng dẫn cho trường hợp chỉ có file thanh toán; profile.py nhận file chuyến đi làm đầu vào chính nên agent tự viết đoạn python riêng; kết quả phụ thuộc trợ lý, khó lặp lại.
