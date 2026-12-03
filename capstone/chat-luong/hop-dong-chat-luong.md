# Hợp đồng chất lượng dữ liệu · nguồn chuyến đi và thanh toán · 2A202603569 Đinh Thị Hường

> Mốc: trước buổi Ngày 5. Hợp đồng là cam kết giữa bên sinh dữ liệu (ứng dụng, hệ thống thanh toán) và bên dùng
> (Data Engineering, báo cáo doanh thu, mô hình tài xế). Mỗi cột ghi kiểu, đơn vị hoặc định dạng, miền giá trị hợp lệ,
> mã quy tắc trong `quy-tac-cde.md` kiểm cột đó, và chiều theo chuẩn ODCS (Open Data Contract Standard):
> `accuracy`, `completeness`, `conformity`, `consistency`, `coverage`, `timeliness`, `uniqueness` (có thể ghi nhiều, cách nhau dấu phẩy).

**Bên cung cấp:** Ứng dụng đặt xe CaseCo (bảng `chuyen_di`), hệ thống thanh toán và các đối tác tích hợp (KS01, HK02, TT03) (bảng `thanh_toan`)
**Bên sử dụng:** Pipeline doanh thu (bước 1–3, dashboard Giám đốc Kinh doanh), Kế toán (đối soát), nhóm Khoa học dữ liệu (bước 4, mô hình chấm điểm tài xế)
**Owner hợp đồng (chức danh):** Trưởng khối Tài chính

| Cột | Kiểu | Đơn vị hoặc định dạng | Miền giá trị hợp lệ | Quy tắc (mã) | Chiều ODCS |
|---|---|---|---|---|---|
| chuyen_di.gia_cuoc_vnd | Số nguyên | Đồng Việt Nam (VND), không phải nghìn đồng | ≥ 0; bắt buộc khi `trang_thai = hoan_thanh`; 0 chỉ khi có `ma_khuyen_mai` (ví dụ FREE100); chuyến hoàn thành có giá dương thì ≥ 1.000 | DQ-R01, DQ-R02, DQ-R10 | conformity, completeness, accuracy |
| chuyen_di.trang_thai | Chữ | Mã thường, gạch dưới, không dấu | {`hoan_thanh`, `huy`}; thêm giá trị mới phải báo trước theo điều khoản dưới | DQ-R03, DQ-R04 | conformity, consistency |
| chuyen_di.tai_xe_id | Chữ | `TX` + 4 chữ số (ví dụ TX0007), không hậu tố | Bắt buộc khi `trang_thai = hoan_thanh`; mỗi tài xế đúng một mã | DQ-R05, DQ-R06 | completeness, uniqueness, conformity |
| chuyen_di.kenh | Chữ | Mã thường, gạch dưới, không dấu | {`ung_dung`, `doi_tac`, `doanh_nghiep`} | DQ-R07 | conformity |
| thanh_toan.so_tien | Số nguyên | Đồng Việt Nam (VND) | > 0; bằng `gia_cuoc_vnd` của chuyến tương ứng khi `don_vi = VND` | DQ-R09 | accuracy, consistency |
| thanh_toan.don_vi | Chữ | Mã tiền tệ | Chỉ `VND` | DQ-R08 | conformity |

## Thay đổi và vi phạm

**Số ngày báo trước khi đổi kiểu hoặc đơn vị:** 14
**Khi bên cung cấp vi phạm hợp đồng, ai quyết định chặn pipeline:** Owner của cột bị vi phạm: Trưởng khối Tài chính với `so_tien`, `don_vi`; Trưởng khối Vận hành với các cột của `chuyen_di`. Data Engineering (custodian) chỉ thực hiện việc chặn. Nếu vi phạm là đổi đơn vị tiền hay cách tổng hợp doanh thu thì phải trình Chủ tịch hội đồng dữ liệu ký (theo RACI Ngày 2).
**dbt contract có bắt được đổi đơn vị không:** Không. dbt model contract chỉ kiểm tên cột và kiểu dữ liệu lúc build; `74000` (đồng) đổi thành `74` (nghìn đồng) vẫn là số nguyên nên contract vẫn xanh, giống pipeline tuần 48 vẫn chạy xanh. Chỉ phần **miền giá trị** và **quy tắc** của hợp đồng này mới bắt được: DQ-R08 (`don_vi` phải là VND), DQ-R10 (giá cước 1–999 đồng là bất thường), DQ-R09 (đối chiếu `so_tien` với `gia_cuoc_vnd`).
