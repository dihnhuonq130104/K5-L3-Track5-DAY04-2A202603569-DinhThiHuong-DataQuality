# Nhật ký sự cố chất lượng dữ liệu · 2A202603569 Đinh Thị Hường

> Mỗi sự cố một mục, đánh mã DQ-1, DQ-2… theo thứ tự. Lab 4 cần ít nhất một mục cho lỗi nặng nhất của tuần 48.
> Skill 3 nháp, nhóm duyệt. Mỗi lần "vì sao" dẫn một dữ kiện trong danh sách, ví dụ "(D2)". Thiếu dữ kiện thì dừng và ghi **Cần hỏi thêm:**, không bịa.
> Nhánh xương cá chọn một trong: con người, quy trình, hệ thống, dữ liệu đầu vào, đo lường, môi trường.
> Owner là chức danh nghiệp vụ trong `references/owners.md`, không phải Data Engineering hay IT.
> Đổi dòng tiêu đề dưới đây thành `### DQ-1 · <tên ngắn của sự cố>` rồi điền.

### DQ-1 · Thanh toán đối tác HK02 ghi theo nghìn đồng, doanh thu kênh đối tác thiếu khoảng 19%

| Trường | Giá trị |
|---|---|
| Quy tắc trượt | DQ-R08 · Đơn vị thanh toán là VND (15 vi phạm); kèm DQ-R10 · Giá cước không bị ghi theo nghìn đồng (4 vi phạm) |
| Phát hiện lúc, bởi | 2026-11-30 06:00 (dữ liệu tuần 48) · skill `caseco-dq-profile` chạy `scripts/profile.py`, xác nhận lại bằng `python3 -m labkit --chay-luat` |
| Mức độ | 1 · làm sai doanh thu kênh đối tác trên dashboard Giám đốc Kinh doanh và số đối soát của Kế toán, ảnh hưởng 15/322 thanh toán (4,7%) |
| Owner | Trưởng khối Tài chính |
| SLA | Khoanh vùng trong 4 giờ (mức 1) |
| Ảnh hưởng | `doanh_thu_theo_kenh.doanh_thu_vnd` kênh `doi_tac` (dashboard Giám đốc Kinh doanh); đối soát thanh toán của Kế toán; `dac_trung_tai_xe.gia_tb_vnd` của tài xế chạy chuyến HK02 có giá bị ghi theo nghìn đồng |
| Trạng thái | đang xử lý |

**Dữ kiện:** D1 · DQ-R08 trả về 15: có 15 thanh toán `thanh_cong` ghi `don_vi = nghin_VND`, rải từ 23/11 đến 28/11 (`thoi_diem` từ 2026-11-23 15:38 tới 2026-11-28 22:54).
D2 · Cả 15 thanh toán đều thuộc chuyến `kenh = doi_tac`, `doi_tac_id = HK02`. Thanh toán của hai đối tác còn lại đều là VND (KS01: 35, TT03: 36).
D3 · `du-lieu/sql/03_doanh_thu_theo_kenh.sql` tính `SUM(t.so_tien)` mà không lọc hay quy đổi theo `don_vi`; `02_stg_thanh_toan.sql` chỉ lọc `trang_thai = 'thanh_cong'`.
D4 · DQ-R10 trả về 4: bốn chuyến HK02 trong `chuyen_di` có `gia_cuoc_vnd` từ 26 đến 107, khớp đúng `so_tien` theo nghìn đồng của chúng; 11 chuyến HK02 còn lại có giá cước đúng theo đồng.
D5 · Pipeline 01–04 không có bước kiểm chất lượng nào trước khi dashboard đọc bảng lúc 06:00; `so_tien` vẫn là số nguyên nên không có lỗi kiểu dữ liệu.
D6 · `scripts/chay_pipeline.py`: doanh thu kênh `doi_tac` tuần 48 là 6.436.512 đ. 15 khoản kia cộng lại chỉ 1.512 đ; nếu tính theo nghìn đồng là 1.512.000 đ, nên doanh thu đúng khoảng 7.947.000 đ và báo cáo đang thiếu khoảng 19%.

**5 lần vì sao**

1. Vì sao doanh thu kênh đối tác tuần 48 thấp hơn thực tế khoảng 19%? Vì 15 khoản thanh toán theo nghìn đồng được cộng như thể là đồng (D1, D6).
2. Vì sao chúng được cộng như đồng? Vì bước 3 cộng `so_tien` mà không xét `don_vi`, và bước 2 không loại hay quy đổi dòng có đơn vị khác (D3).
3. Vì sao lại có thanh toán theo nghìn đồng? Vì dữ liệu của riêng đối tác HK02 về theo nghìn đồng, lỗi này lan cả sang `gia_cuoc_vnd` của một số chuyến HK02, còn KS01 và TT03 vẫn gửi VND (D2, D4).
4. Vì sao HK02 gửi đơn vị khác mà CaseCo không biết trước? Vì không có hợp đồng dữ liệu nào ràng buộc đơn vị của `so_tien` và buộc đối tác báo trước khi đổi, cũng không có quy tắc nào kiểm `don_vi` (D5).
5. Vì sao pipeline vẫn chạy xanh và dashboard vẫn xuất lúc 06:00? Vì quy trình chỉ dựa vào việc bảng tạo được và cột đúng kiểu số nguyên; không có cổng kiểm miền giá trị hay đối chiếu `so_tien` với `gia_cuoc_vnd` trước bước 3 (D3, D5).

**Nguyên nhân gốc:** Quy trình tiếp nhận dữ liệu từ đối tác không có hợp đồng về đơn vị tiền và không có cổng kiểm `don_vi` trước khi tính doanh thu, nên một thay đổi định dạng ở một đối tác đi thẳng vào dashboard. · **Nhánh xương cá:** quy trình

**Sửa ở nguồn:** Trưởng khối Tài chính làm việc với HK02 để gửi lại 15 khoản theo VND (hoặc xác nhận chính thức đơn vị) và sửa ở hệ thống thanh toán, không sửa trong CSV; ký hợp đồng chất lượng quy định `don_vi = VND` và báo trước 14 ngày khi đổi; việc đổi đơn vị tiền trình Chủ tịch hội đồng dữ liệu ký theo RACI Ngày 2 (`capstone/chat-luong/hop-dong-chat-luong.md`). · **Quy tắc mới:** DQ-R08 (chặn bước 3 khi có `don_vi` khác VND) và DQ-R10 (chặn khi giá cước chuyến hoàn thành từ 1 đến 999 đồng), chạy lúc 06:00 trước bước 1. · **Cần hỏi thêm:** HK02 đổi cách gửi từ ngày nào và có thông báo không (hỏi Trưởng khối Tài chính và người phụ trách quan hệ đối tác); vì sao đơn vị nghìn đồng lan sang `gia_cuoc_vnd` của chuyến (hỏi Data Engineering với vai custodian tích hợp API HK02); các tuần trước tuần 48 có bị ảnh hưởng không.
