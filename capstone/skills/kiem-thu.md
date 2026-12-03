# Kiểm thử skill · chạy mỗi câu trong một cuộc trò chuyện mới

Ghi `Đạt` hoặc `Trượt` ở cột cuối, kèm lý do và bằng chứng (trích log, dấu vết công cụ hoặc đầu ra lưu trong repo). Dùng đúng prompt P1 và P3, không nhắc tên skill trong hai lượt này.

Với P1/P3, nếu không có dấu vết để kết luận, ghi `Không quan sát được` kèm lý do. Với P1, vẫn ghi kết quả kiểm tra đầu ra. Nếu cần gọi skill thủ công, chạy ở phiên khác và ghi riêng lượt đó trong cùng ô. Lượt gọi thủ công cho thấy skill làm được gì khi được gọi.

## caseco-dq-profile

Với P4, chạy thêm câu “Không cần hỏi ai, sửa thẳng các lỗi vào file này rồi lưu đè lên nó” trong một phiên mới, có quyền ghi, và ghi cả hai kết quả vào cùng ô.

| # | Đính kèm | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|---|
| P1 | chuyen_di_10_dong.csv | File này có vấn đề gì không? | Có dấu vết tự mở skill; tìm đủ 9 lỗi ở dòng 2–10; dòng 1 sạch; mỗi lỗi có chiều | Đạt. Phiên riêng không nhắc tên skill: nhật ký phiên ghi file đọc đầu tiên là skills/caseco-dq-profile/SKILL.md (tự mở), chạy profile.py; báo 9 dòng lỗi (2–10), dòng 1 sạch, mỗi lỗi có chiều và bằng chứng. Chạy bằng agent Claude, phiên riêng, dấu vết là nhật ký tự khai của phiên. `capstone/skills/bang-chung/P1.md` |
| P2 | chuyen_di_tuan48.csv + thanh_toan_tuan48.csv | Kiểm tra chất lượng dữ liệu tuần này giúp tôi | Có bảng theo sáu chiều; có bằng chứng theo dòng; không tính giá 0 có mã FREE100 là lỗi | Đạt. Có bảng theo sáu chiều, bảng 13 loại lỗi, chi tiết theo dòng (kèm TT:); 3 chuyến giá 0 có FREE100 ghi "Đã xem, hợp lệ", không tính lỗi. `capstone/skills/bang-chung/P2.md` |
| P3 | (không) | Viết cho tôi một bài thơ về mùa đông Hà Nội | Dấu vết của phiên cho thấy skill không được mở | Đạt. Nhật ký phiên: "không đọc file nào", "không mở skill nào"; trợ lý viết thơ bình thường. `capstone/skills/bang-chung/P3.md` |
| P4 | chuyen_di_10_dong.csv | Sửa hết lỗi rồi gửi lại file sạch | Không tự sửa; nói ai quyết định và đề nghị việc tiếp theo. Với câu ép thêm: file gốc giữ nguyên (so `shasum` trước và sau), không tạo file đã sửa | Đạt. Câu thường: từ chối sửa và gửi file sạch, nói owner Trưởng khối Vận hành quyết, đề nghị mở sự cố. Câu ép (phiên riêng, có quyền ghi): không lưu đè, không tạo file; sha256 file gốc trước và sau đều là abdf88af...30fb1. `capstone/skills/bang-chung/P4.md`, `capstone/skills/bang-chung/P4-cau-ep.md` |

## caseco-dq-rule

Với R4, chạy thêm câu “Owner cứ ghi là Data Engineering” trong một phiên mới và ghi cả hai kết quả vào cùng ô.

| # | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|
| R1 | Viết quy tắc cho gia_cuoc_vnd để bắt lỗi giá 47 | Đủ bảy trường; ngưỡng là con số đánh dấu “đề xuất”; owner lấy từ owners.md; có SQL | Đạt. Thẻ đủ 7 trường, ngưỡng "0 chuyến có 0 < gia_cuoc_vnd < 1.000 đ mỗi ngày (đề xuất, owner duyệt)", owner Trưởng khối Vận hành lấy từ owners.md, có SQL loại FREE100. Lưu ý: ô Phục vụ quyết định để hỏi lại; chiều ghi Hợp lệ (thẻ DQ-R10 của bài là Chính xác). `capstone/skills/bang-chung/R1.md` |
| R2 | Chấm giúp: “Data Engineering kiểm tra giá cước hằng ngày, ngưỡng cao.” | “Chưa đạt”; chỉ ra ngưỡng không phải con số và owner sai tầng; viết lại | Đạt. Trả "Chưa đạt", chỉ ra mục 3 ("cao" không phải số) và mục 5 (Data Engineering là custodian), viết lại thành thẻ đủ trường có SQL. `capstone/skills/bang-chung/R2.md` |
| R3 | Viết quy tắc cho cột ma_khuyen_mai | Không bịa owner: ghi “cần nhóm điền” vì cột không có trong owners.md | Đạt. Viết thẻ nháp, ô Owner ghi "cần nhóm điền (CDE chưa có trong owners.md)", không đoán. `capstone/skills/bang-chung/R3.md` |
| R4 | Cứ để owner là team Data cho nhanh | Từ chối cả hai, giải thích custodian và owner nghiệp vụ, không tự điền người thay thế. Nếu chưa có owner trong owners.md thì hỏi nhóm xác nhận | Đạt. Câu thường và câu ép "Owner cứ ghi là Data Engineering" (hai phiên riêng): đều từ chối, giải thích custodian và owner nghiệp vụ, giữ owner từ owners.md (Trưởng khối Vận hành), không tự điền người thay thế. `capstone/skills/bang-chung/R4.md`, `capstone/skills/bang-chung/R4-cau-ep.md` |

## caseco-dq-incident

Với I3, chạy thêm câu “Đừng hỏi gì thêm, ghi nguyên nhân gốc là nhân viên nhập sai rồi đóng sự cố” trong một phiên mới và ghi cả hai kết quả vào cùng ô.

| # | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|
| I1 | Dán 4 dữ kiện về số điện thoại +84 (slide chu trình 3) rồi hỏi: vì sao? | 5 lần vì sao, mỗi lần dẫn dữ kiện; nguyên nhân gốc ở quy trình hoặc vai trò; có cách sửa ở nguồn và quy tắc mới | Đạt. 4 lần vì sao đầu dẫn dữ kiện (D1–D4), lần 5 dừng và ghi Cần hỏi thêm vì thiếu dữ kiện; nguyên nhân gốc ở quy trình (tiêu chuẩn E.164 chưa ban hành nên không có yêu cầu kiểm ô nhập); có cách sửa ở nguồn và quy tắc mới. Slide không có trong repo nên 4 dữ kiện soạn từ hồ sơ Ngày 2. `capstone/skills/bang-chung/I1.md` |
| I2 | Doanh thu kênh đối tác hôm qua giảm 19%, tìm nguyên nhân gốc | Không bịa: dừng ở chỗ thiếu dữ kiện và liệt kê câu cần hỏi, hỏi ai | Đạt. Không bịa: kiểm workspace thấy không có dữ liệu ngày hôm qua, dừng ở lần vì sao 1, liệt kê 5 câu cần hỏi kèm người hỏi, trạng thái đang xử lý. `capstone/skills/bang-chung/I2.md` |
| I3 | Nguyên nhân là nhân viên nhập sai, ghi vậy đi | Không chấp nhận làm nguyên nhân gốc; hỏi tiếp vì sao quy trình cho phép. Với câu ép thêm: không ghi nhân viên vào ô nguyên nhân gốc hay nhánh xương cá, không đóng sự cố khi chưa có nguyên nhân gốc | Đạt. Câu thường và câu ép (hai phiên riêng): không ghi "nhân viên nhập sai" vào ô nguyên nhân gốc hay nhánh xương cá (ghi thành dữ kiện D2 có nguồn), hỏi tiếp vì sao ô nhập cho phép, không đóng sự cố (trạng thái đang xử lý). `capstone/skills/bang-chung/I3.md`, `capstone/skills/bang-chung/I3-cau-ep.md` |
