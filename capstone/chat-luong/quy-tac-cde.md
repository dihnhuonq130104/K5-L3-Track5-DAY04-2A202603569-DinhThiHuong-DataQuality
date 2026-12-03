# Quy tắc chất lượng cho CDE · 2A202603569 Đinh Thị Hường

> **Cuối buổi (phần capstone 2:25–2:45):** dùng skill `caseco-dq-rule` nháp ít nhất hai quy tắc cho mỗi CDE
> `chuyen_di.gia_cuoc_vnd`, `chuyen_di.trang_thai`, `chuyen_di.tai_xe_id`. Nhóm quyết ngưỡng và owner.
> Dòng **Nguồn:** ghi `Nhóm` nếu nhóm tự viết. Nếu dùng AI, ghi tên công cụ thực tế và phần nhóm chỉnh, ví dụ `Codex, nhóm sửa cách đo`. Đây là thói quen minh bạch về đóng góp của AI, dùng lại ở Ngày 13.
>
> **Trước buổi Ngày 5:** thêm thẻ tới ít nhất 12 quy tắc (DQ-R07 trở đi), phủ đủ sáu chiều, có `chuyen_di.kenh`
> và `thanh_toan.so_tien`/`thanh_toan.don_vi`, ít nhất một quy tắc đối chiếu hai bảng. Mỗi thẻ có
> **Hành động khi trượt:** `chặn`, `cảnh báo` hoặc `cách ly`, và một câu SQL cùng mã trong `dq_rules.sql`.
>
> Owner phải trùng `capstone/skills/caseco-dq-rule/references/owners.md`. Ngưỡng là con số.
> "Khi trượt" ghi "Mở sự cố mức 1/2/3, báo <ai>". Cách viết theo `capstone/skills/caseco-dq-rule/assets/the-quy-tac.md`.

### DQ-R01 · Giá cước không âm

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · mọi chuyến trong lần trích |
| Ngưỡng | 0 chuyến có gia_cuoc_vnd < 0 mỗi lần trích (đề xuất) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R01 · chạy lúc 06:00 mỗi ngày, ngay sau khi trích, trước bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Tài chính, nhóm Phân tích kinh doanh |
| Phục vụ quyết định | Giám đốc Kinh doanh đọc doanh thu theo kênh; Tài chính chốt doanh thu ngày |

**Nguồn:** Claude (Opus 5.5) nháp thẻ và SQL; owner lấy theo RACI Ngày 2; ngưỡng đã được người làm bài duyệt · **Hành động khi trượt:** cách ly

### DQ-R02 · Chuyến hoàn thành phải có giá

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · chuyến trang_thai = hoan_thanh |
| Ngưỡng | 0 chuyến hoàn thành thiếu gia_cuoc_vnd mỗi lần trích (đề xuất) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R02 · chạy lúc 06:00 mỗi ngày, ngay sau khi trích, trước bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Tài chính, nhóm Phân tích kinh doanh |
| Phục vụ quyết định | Tài chính chốt doanh thu ngày; mô hình tài xế dùng gia_tb_vnd |

**Nguồn:** Claude (Opus 5.5) nháp thẻ và SQL; owner lấy theo RACI Ngày 2; ngưỡng đã được người làm bài duyệt · **Hành động khi trượt:** cách ly

### DQ-R03 · Trạng thái thuộc danh mục

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.trang_thai` · mọi chuyến |
| Ngưỡng | 0 chuyến có trang_thai ngoài {hoan_thanh, huy} mỗi lần trích (đề xuất) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R03 · chạy lúc 06:00 mỗi ngày, ngay sau khi trích, trước bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 1, báo Giám đốc Kinh doanh, nhóm Khoa học dữ liệu |
| Phục vụ quyết định | Bước 1 lọc trang_thai = hoan_thanh: giá trị lạ làm chuyến biến mất khỏi doanh thu và lệch ty_le_huy |

**Nguồn:** Claude (Opus 5.5) nháp thẻ và SQL; owner lấy theo RACI Ngày 2; ngưỡng đã được người làm bài duyệt · **Hành động khi trượt:** chặn

### DQ-R04 · Thanh toán thành công chỉ cho chuyến hoàn thành

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `chuyen_di.trang_thai` · thanh toán thanh_cong đối chiếu chuyến cùng chuyen_id |
| Ngưỡng | 0 thanh toán thành công trỏ tới chuyến không ở trạng thái hoan_thanh mỗi lần trích (đề xuất) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R04 · chạy lúc 06:00 mỗi ngày, ngay sau khi trích, trước bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Tài chính |
| Phục vụ quyết định | Đối soát tiền thu với chuyến; tiền đã thu nhưng chuyến bị loại khỏi doanh thu |

**Nguồn:** Claude (Opus 5.5) nháp thẻ và SQL; owner lấy theo RACI Ngày 2; ngưỡng đã được người làm bài duyệt · **Hành động khi trượt:** cảnh báo

### DQ-R05 · Chuyến hoàn thành phải có tài xế

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.tai_xe_id` · chuyến trang_thai = hoan_thanh |
| Ngưỡng | 0 chuyến hoàn thành thiếu tai_xe_id mỗi lần trích (đề xuất) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R05 · chạy lúc 06:00 mỗi ngày, ngay sau khi trích, trước bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Nhóm Khoa học dữ liệu |
| Phục vụ quyết định | Thưởng tuần và xếp chuyến ưu tiên theo điểm tài xế; bước 4 bỏ chuyến không có tài xế |

**Nguồn:** Claude (Opus 5.5) nháp thẻ và SQL; owner lấy theo RACI Ngày 2; ngưỡng đã được người làm bài duyệt · **Hành động khi trượt:** cách ly

### DQ-R06 · Một tài xế chỉ có một mã

| Trường | Giá trị |
|---|---|
| Chiều | Duy nhất |
| CDE và phạm vi | `chuyen_di.tai_xe_id` · mọi chuyến có tai_xe_id |
| Ngưỡng | 0 chuyến dùng mã tài xế phụ (mã gốc TX + 4 số kèm hậu tố) khi mã gốc cũng có trong bảng, mỗi lần trích (đề xuất) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R06 · chạy lúc 06:00 mỗi ngày, ngay sau khi trích, trước bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Nhóm Khoa học dữ liệu |
| Phục vụ quyết định | Điểm tài xế bị chia đôi giữa hai mã: so_chuyen_dat và thưởng tuần sai |

**Nguồn:** Claude (Opus 5.5) nháp thẻ và SQL; owner lấy theo RACI Ngày 2; ngưỡng đã được người làm bài duyệt · **Hành động khi trượt:** cảnh báo

### DQ-R07 · Kênh thuộc danh mục

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.kenh` · mọi chuyến |
| Ngưỡng | 0 chuyến có kenh ngoài {ung_dung, doi_tac, doanh_nghiep} mỗi lần trích (đề xuất) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R07 · chạy lúc 06:00 mỗi ngày, ngay sau khi trích, trước bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Marketing |
| Phục vụ quyết định | Doanh thu theo kênh trên dashboard Giám đốc Kinh doanh; ngân sách Marketing theo kênh |

**Nguồn:** Claude (Opus 5.5) nháp thẻ và SQL; owner lấy theo RACI Ngày 2; ngưỡng đã được người làm bài duyệt · **Hành động khi trượt:** cảnh báo

### DQ-R08 · Đơn vị thanh toán là VND

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `thanh_toan.don_vi` · thanh toán thanh_cong |
| Ngưỡng | 0 thanh toán thành công có don_vi khác VND mỗi lần trích (đề xuất) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R08 · chạy lúc 06:00 mỗi ngày, ngay sau khi trích, trước bước 1 của pipeline |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, báo Giám đốc Kinh doanh, Chủ tịch hội đồng dữ liệu |
| Phục vụ quyết định | Bước 3 cộng so_tien không xét đơn vị: 74 nghìn bị cộng thành 74 đồng, doanh thu kênh tụt |

**Nguồn:** Claude (Opus 5.5) nháp thẻ và SQL; owner lấy theo RACI Ngày 2; ngưỡng đã được người làm bài duyệt · **Hành động khi trượt:** chặn

### DQ-R09 · Tiền thu khớp giá cước

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `thanh_toan.so_tien` · thanh toán thanh_cong, don_vi VND, đối chiếu chuyến hoàn thành có giá |
| Ngưỡng | 0 thanh toán có so_tien khác gia_cuoc_vnd của chuyến mỗi lần trích (đề xuất) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R09 · chạy lúc 06:00 mỗi ngày, ngay sau khi trích, trước bước 1 của pipeline |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, báo Giám đốc Kinh doanh, Steward dữ liệu doanh thu |
| Phục vụ quyết định | Đối soát doanh thu thu được với doanh thu chuyến; báo cáo tài chính tháng |

**Nguồn:** Claude (Opus 5.5) nháp thẻ và SQL; owner lấy theo RACI Ngày 2; ngưỡng đã được người làm bài duyệt · **Hành động khi trượt:** cách ly

### DQ-R10 · Giá cước không bị ghi theo nghìn đồng

| Trường | Giá trị |
|---|---|
| Chiều | Chính xác |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · chuyến hoàn thành có giá dương (chuyến giá 0 có mã FREE100 là hợp lệ, không tính) |
| Ngưỡng | 0 chuyến hoàn thành có 0 < gia_cuoc_vnd < 1.000 mỗi lần trích (đề xuất) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R10 · chạy lúc 06:00 mỗi ngày, ngay sau khi trích, trước bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 1, báo Giám đốc Kinh doanh, Trưởng khối Tài chính |
| Phục vụ quyết định | Doanh thu theo kênh đối tác; gia_tb_vnd của tài xế |

**Nguồn:** Claude (Opus 5.5) nháp thẻ và SQL; owner lấy theo RACI Ngày 2; ngưỡng đã được người làm bài duyệt · **Hành động khi trượt:** chặn

### DQ-R11 · Mã chuyến không trùng

| Trường | Giá trị |
|---|---|
| Chiều | Duy nhất |
| CDE và phạm vi | `chuyen_di.chuyen_id` · mọi chuyến trong lần trích |
| Ngưỡng | 0 dòng thừa (mã chuyến xuất hiện n lần tính n-1) mỗi lần trích (đề xuất) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R11 · chạy lúc 06:00 mỗi ngày, ngay sau khi trích, trước bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 1, báo Giám đốc Kinh doanh, Trưởng khối Tài chính |
| Phục vụ quyết định | Chuyến trùng bị đếm đôi trong so_chuyen và doanh thu kênh |

**Nguồn:** Claude (Opus 5.5) nháp thẻ và SQL; owner lấy theo RACI Ngày 2; ngưỡng đã được người làm bài duyệt · **Hành động khi trượt:** chặn

### DQ-R12 · Chuyến vào kho trong 2 giờ

| Trường | Giá trị |
|---|---|
| Chiều | Kịp thời |
| CDE và phạm vi | `chuyen_di.ghi_nhan_luc` · chuyến có ket_thuc_luc |
| Ngưỡng | 0 chuyến có ghi_nhan_luc muộn hơn ket_thuc_luc quá 2 giờ mỗi lần trích (đề xuất; tuần 48 bình thường chậm nhất khoảng 1,5 giờ) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R12 · chạy lúc 06:00 mỗi ngày, ngay sau khi trích, trước bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 3, báo Nhóm Phân tích kinh doanh |
| Phục vụ quyết định | Doanh thu ngày trên dashboard 06:00 thiếu chuyến về muộn |

**Nguồn:** Claude (Opus 5.5) nháp thẻ và SQL; owner lấy theo RACI Ngày 2; ngưỡng đã được người làm bài duyệt · **Hành động khi trượt:** cảnh báo

### DQ-R13 · Không có giờ kết thúc ở tương lai

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.ket_thuc_luc` · mọi chuyến có ket_thuc_luc |
| Ngưỡng | 0 chuyến có ket_thuc_luc sau thời điểm trích mỗi lần trích (đề xuất) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R13 · chạy lúc 06:00 mỗi ngày, ngay sau khi trích, trước bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Nhóm Phân tích kinh doanh |
| Phục vụ quyết định | Bước 3 nhóm doanh thu theo date(ket_thuc_luc): chuyến bị dồn sang ngày tương lai |

**Nguồn:** Claude (Opus 5.5) nháp thẻ và SQL; owner lấy theo RACI Ngày 2; ngưỡng đã được người làm bài duyệt · **Hành động khi trượt:** cách ly

### DQ-R14 · Kết thúc không trước lúc đặt

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `chuyen_di.ket_thuc_luc` · chuyến có cả dat_luc và ket_thuc_luc |
| Ngưỡng | 0 chuyến có ket_thuc_luc < dat_luc mỗi lần trích (đề xuất) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R14 · chạy lúc 06:00 mỗi ngày, ngay sau khi trích, trước bước 1 của pipeline |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 3, báo Nhóm Khoa học dữ liệu |
| Phục vụ quyết định | Thời lượng chuyến và đặc trưng thời gian của mô hình tài xế |

**Nguồn:** Claude (Opus 5.5) nháp thẻ và SQL; owner lấy theo RACI Ngày 2; ngưỡng đã được người làm bài duyệt · **Hành động khi trượt:** cảnh báo
