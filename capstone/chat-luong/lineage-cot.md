# Lineage cấp cột · pipeline doanh thu và đặc trưng tài xế · 2A202603569 Đinh Thị Hường

> Mốc: trước buổi Ngày 5. Đọc bốn file `du-lieu/sql/01…04_*.sql` và chạy `python3 scripts/chay_pipeline.py` để xem các bảng phía sau.
> Mỗi dòng là **một cạnh**: cột đích lấy giá trị (hoặc bị ảnh hưởng) từ một cột nguồn. Viết cột dạng `bang.cot`, đúng tên trong pipeline.
> Loại và kiểu con theo OpenLineage (column lineage facet):
>
> - `DIRECT`: giá trị cột đích tính từ cột nguồn. Kiểu con `IDENTITY` (chép nguyên), `TRANSFORMATION` (biến đổi từng dòng), `AGGREGATION` (gộp nhiều dòng: SUM, AVG, COUNT, MAX).
> - `INDIRECT`: cột nguồn không vào giá trị nhưng quyết định dòng nào có mặt hoặc nhóm thế nào. Kiểu con `FILTER` (WHERE), `JOIN` (ON), `GROUP_BY`, `SORT`, `WINDOW`, `CONDITIONAL` (CASE WHEN).
>
> Cạnh INDIRECT là cạnh hay bị bỏ sót nhất, và cũng là cạnh làm hỏng báo cáo khi nguồn đổi giá trị. Cần ít nhất 12 cạnh,
> có cạnh tới `doanh_thu_theo_kenh` và `dac_trung_tai_xe`, có ít nhất một cạnh `FILTER`, `JOIN` và `CONDITIONAL`.
> Hai dòng đầu là ví dụ đã điền; giữ hoặc sửa, rồi điền tiếp. Xóa các dòng "…" còn thừa.

| Cột đích | Cột nguồn | Loại | Kiểu con | Bước SQL |
|---|---|---|---|---|
| stg_chuyen_di.gia_cuoc_vnd | chuyen_di.gia_cuoc_vnd | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.gia_cuoc_vnd | chuyen_di.trang_thai | INDIRECT | FILTER | 01_stg_chuyen_di.sql |
| stg_chuyen_di.chuyen_id | chuyen_di.chuyen_id | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.kenh | chuyen_di.kenh | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.ket_thuc_luc | chuyen_di.ket_thuc_luc | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.kenh | chuyen_di.trang_thai | INDIRECT | FILTER | 01_stg_chuyen_di.sql |
| stg_thanh_toan.so_tien | thanh_toan.so_tien | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| stg_thanh_toan.don_vi | thanh_toan.don_vi | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| stg_thanh_toan.chuyen_id | thanh_toan.chuyen_id | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| stg_thanh_toan.so_tien | thanh_toan.trang_thai | INDIRECT | FILTER | 02_stg_thanh_toan.sql |
| doanh_thu_theo_kenh.ngay | stg_chuyen_di.ket_thuc_luc | DIRECT | TRANSFORMATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.kenh | stg_chuyen_di.kenh | DIRECT | IDENTITY | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.so_chuyen | stg_chuyen_di.chuyen_id | DIRECT | AGGREGATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_thanh_toan.so_tien | DIRECT | AGGREGATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_thanh_toan.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_chuyen_di.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_chuyen_di.kenh | INDIRECT | GROUP_BY | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_chuyen_di.ket_thuc_luc | INDIRECT | GROUP_BY | 03_doanh_thu_theo_kenh.sql |
| dac_trung_tai_xe.tai_xe_id | chuyen_di.tai_xe_id | DIRECT | IDENTITY | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.so_chuyen_dat | chuyen_di.tai_xe_id | INDIRECT | GROUP_BY | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.so_chuyen_dat | chuyen_di.tai_xe_id | INDIRECT | FILTER | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.ty_le_huy | chuyen_di.trang_thai | INDIRECT | CONDITIONAL | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.gia_tb_vnd | chuyen_di.gia_cuoc_vnd | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.gia_tb_vnd | chuyen_di.trang_thai | INDIRECT | CONDITIONAL | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.chuyen_cuoi_luc | chuyen_di.ket_thuc_luc | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |

> Điểm đáng chú ý: `stg_thanh_toan.don_vi` được chép sang bước 2 nhưng **không có cạnh nào từ nó tới bước 3**. Bước 3 cộng `so_tien` mà không đọc `don_vi`, nên đơn vị sai đi thẳng vào `doanh_thu_vnd` (sự cố DQ-1).

## Phân tích tác động

**Thay đổi:** Hệ thống thanh toán của một đối tác (như HK02 ở tuần 48) bắt đầu ghi `thanh_toan.so_tien` theo nghìn đồng và đặt `thanh_toan.don_vi = 'nghin_VND'`; kiểu cột vẫn là số nguyên.
**Cột hạ nguồn bị ảnh hưởng:** `thanh_toan.so_tien` → `stg_thanh_toan.so_tien` (IDENTITY) → `doanh_thu_theo_kenh.doanh_thu_vnd` (AGGREGATION, SUM) của kênh `doi_tac`, mọi ngày có chuyến của đối tác đó. `stg_thanh_toan.don_vi` dừng ở bước 2 nên không chặn được gì. Nếu đơn vị nghìn đồng lan sang `chuyen_di.gia_cuoc_vnd` (như 4 chuyến HK02 tuần 48) thì còn chạm `dac_trung_tai_xe.gia_tb_vnd` (AGGREGATION, AVG) của tài xế chạy chuyến đó.
**Báo cho:** Trưởng khối Tài chính (owner `thanh_toan.so_tien`, `thanh_toan.don_vi`), Giám đốc Kinh doanh (người đọc dashboard doanh thu theo kênh), Chủ tịch hội đồng dữ liệu (đổi đơn vị tiền là quyết định của hội đồng theo RACI Ngày 2); Trưởng khối Vận hành và nhóm Khoa học dữ liệu nếu giá cước chuyến cũng bị ảnh hưởng.
**Chặn, cảnh báo hay cách ly:** chặn
**Vì sao:** Doanh thu kênh đối tác tuần 48 bị báo thiếu khoảng 19% (6.436.512 đ thay vì khoảng 7.947.000 đ), là số dùng để quyết định ngân sách và hoa hồng đối tác. Dashboard trễ vài giờ rẻ hơn nhiều so với một quyết định dựa trên số sai, nên DQ-R08 chặn bước 3 cho tới khi Trưởng khối Tài chính xác nhận đơn vị.

## Chất lượng cho mô hình

**Đặc trưng nào bị lỗi tuần 48 làm sai, và sai theo hướng nào:** Với chuyến ghi `trang_thai = 'hoan thanh'`, `gia_tb_vnd` bỏ qua giá của chúng vì CASE chỉ nhận đúng `'hoan_thanh'`. `ty_le_huy` tuần này chưa sai vì giá trị lạ vẫn không phải `'huy'`, nhưng chỉ cần nguồn ghi sai chính tả `'huy'` (ví dụ `'Huy'`) là tỷ lệ hủy bị **thấp đi** mà không có báo lỗi nào. `gia_tb_vnd` bị **kéo thấp mạnh** bởi giá âm (-103.000, -145.000) và giá ghi theo nghìn đồng (26–107). `so_chuyen_dat` bị **chia nhỏ** khi một tài xế có hai mã (ví dụ `TX0023` và `TX0023-B`), làm điểm của cả hai mã thấp hơn thực tế. `so_chuyen_dat` còn bị **đếm dư** do chuyến trùng `chuyen_id`, và 4 chuyến hoàn thành không có `tai_xe_id` bị loại khỏi đặc trưng. `chuyen_cuoi_luc` bị **đẩy sang tương lai** (tháng 12) với chuyến có `ket_thuc_luc` sai tháng.
**Lệch giữa lúc huấn luyện và lúc chạy:** Bước 4 đọc thẳng `chuyen_di` gốc, không đi qua bước 1. Nếu bộ dữ liệu huấn luyện được làm sạch hoặc chuẩn hóa (ví dụ gộp `'hoan thanh'` về `'hoan_thanh'`, gộp mã `-B`, loại giá âm) còn lúc chạy mỗi thứ Hai mô hình nhận đặc trưng tính từ bảng thô, thì cùng một tài xế có giá trị đặc trưng khác nhau giữa hai lúc. Mô hình chấm điểm sai một cách âm thầm, kéo theo xếp chuyến ưu tiên và thưởng tuần sai. Cách chặn: đặc trưng lúc huấn luyện và lúc chạy phải tính bằng cùng một đoạn SQL, trên dữ liệu đã qua cùng một bộ quy tắc.
**Quy tắc nào của nhóm nên chạy trước bước 4:** DQ-R03 (trạng thái thuộc danh mục), DQ-R05 (chuyến hoàn thành có tài xế), DQ-R06 (một tài xế một mã), DQ-R01 và DQ-R10 (giá âm, giá theo nghìn đồng), DQ-R11 (mã chuyến trùng) và DQ-R13 (giờ kết thúc ở tương lai). Bước 4 chỉ chạy khi các quy tắc chặn đều xanh; dòng vi phạm quy tắc cách ly thì bị loại khỏi phần tính đặc trưng.
