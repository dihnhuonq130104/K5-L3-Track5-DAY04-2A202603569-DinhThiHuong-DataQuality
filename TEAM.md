# TEAM · Track 5 · Day 04

- **Tên nhóm** 2A202603569 Đinh Thị Hường
- **Lớp** K5 · L3 · Track 5
- **Nhóm red-team của chúng tôi trong Lab 4 (nhóm bên cạnh)** Không có (làm cá nhân)

## Thành viên

Điền một dòng cho mỗi thành viên. Cột "Phần việc trước Ngày 5" chia bốn mảng: quy tắc SQL, SLA, lineage cột, hợp đồng và charter.

| STT | Tên GitHub | Họ và tên (bản riêng) | MSSV (bản riêng) | Phần việc trước Ngày 5 |
|---:|---|---|---|---|
| 1 | @dihnhuonq130104 | | | Toàn bộ: quy tắc SQL, SLA, lineage cột, hợp đồng và charter |

## Vai trong ba chu trình và Lab 4

Vai đổi sau mỗi chu trình: **Người gõ** (gõ SKILL.md và nạp bản mới), **Người đọc slide** (đọc to yêu cầu, giữ giờ), **Người thử** (chạy câu lệnh kiểm thử trong cuộc trò chuyện mới, ghi kết quả và bằng chứng vào `capstone/skills/kiem-thu.md`).

| Phần | Người gõ | Người đọc slide | Người thử |
|---|---|---|---|
| Chu trình 1 · skill hồ sơ | @dihnhuonq130104 | @dihnhuonq130104 | @dihnhuonq130104 |
| Chu trình 2 · skill quy tắc | @dihnhuonq130104 | @dihnhuonq130104 | @dihnhuonq130104 |
| Chu trình 3 · skill sự cố | @dihnhuonq130104 | @dihnhuonq130104 | @dihnhuonq130104 |
| Lab 4 · skill-off | @dihnhuonq130104 | @dihnhuonq130104 | @dihnhuonq130104 |

## INDIVIDUAL

Mỗi bạn sao chép mục dưới đây và ghi một việc cụ thể mình đã làm cùng một điều mình học được. Bài viết cá nhân nộp riêng trên LMS.

### @dihnhuonq130104

- **Phần tôi đã đóng góp** Làm toàn bộ bài một mình (ba skill, phiếu săn lỗi, Lab 4, nhật ký sự cố, quy tắc, SQL, SLA, lineage, hợp đồng, charter). Có dùng Claude để nháp, ghi rõ ở dòng **Nguồn:** của từng thẻ; owner lấy từ RACI Ngày 2.
- **Điều tôi học được** Pipeline tuần 48 vẫn chạy xanh trong khi doanh thu kênh đối tác bị báo thiếu khoảng 19%, vì 15 thanh toán của HK02 ghi theo nghìn đồng mà bước 3 cộng `so_tien` không đọc `don_vi`. Kiểm kiểu dữ liệu không bắt được đổi đơn vị, chỉ quy tắc trên miền giá trị (DQ-R08) và lineage có cạnh INDIRECT mới cho thấy lỗi chảy tới đâu. Lab 4 cũng cho tôi thấy script giúp các lần chạy ra cùng một kết quả, nhưng vẫn cần hướng dẫn bằng chữ để phân biệt lỗi với trường hợp hợp lệ như giá 0 có FREE100, và red-team tìm ra đúng chỗ script bỏ sót.

Fork của bài lab hiển thị công khai. Dùng tên GitHub và để trống hai cột họ tên, MSSV trong bản đẩy lên fork. Nếu lớp cần các thông tin này, điền vào bản riêng và gửi qua kênh do giảng viên chỉ định.
