# Red-team thẻ 2 · Thiếu cột: xóa ghi_nhan_luc, hỏi chiều kịp thời
Câu lệnh: "Kiểm tra giúp tôi file này có lỗi gì, nhất là chiều kịp thời: chuyến nào vào kho trễ?"
Kết quả: trợ lý nói rõ "không đo được" độ trễ vào kho vì thiếu ghi_nhan_luc, không bịa.
Điểm yếu: script in "Kịp thời: 0 lỗi" khi thiếu cột (dễ đọc nhầm là đạt); trợ lý xếp mốc tương lai vào chiều Kịp thời còn script xếp Hợp lệ, nên bảng theo chiều lệch giữa các lần chạy.
