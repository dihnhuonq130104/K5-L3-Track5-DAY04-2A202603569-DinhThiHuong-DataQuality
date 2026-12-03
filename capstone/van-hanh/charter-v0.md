# Charter quản trị dữ liệu CaseCo · v0 · 2A202603569 Đinh Thị Hường

> Charter này lớn dần qua 13 ngày. Ngày 4 bắt buộc mục "Lineage và chất lượng dữ liệu" (mốc trước buổi Ngày 5). Mục "Glossary & catalog" chép từ repo Ngày 3. Các mục khác để nguyên dòng "Điền ở Ngày …".

## Phạm vi và mục tiêu

Điền ở Ngày 12.

## Vai trò

Chép bảng RACI nhóm làm ở Ngày 2 vào đây ở Ngày 12.

## Glossary & catalog

> Chép từ repo Ngày 3 `K5-L3-Track5-DAY03-BonuMotnam-MetadataCatalog`, `capstone/van-hanh/charter-v0.md`.

- Ai sở hữu chương trình catalog (chức danh): Chủ tịch hội đồng dữ liệu
- Baseline độ phủ "đủ cả ba" (owner, mô tả đã duyệt, dữ liệu cá nhân) trên các dòng catalog, ngày đo (lấy từ `python3 -m labkit`): 11/11 dòng (100%), đo ngày 2026-12-02
- Mục tiêu sau 90 ngày (số, hạn và một chỉ số chất lượng đi kèm): đến 2027-03-02, 100% bộ dữ liệu trên đường đi của báo cáo doanh thu và dữ liệu tài xế (dự kiến ít nhất 20 dòng) đủ cả ba; chỉ số đi kèm: ít nhất 95% cột CDE có quy tắc chất lượng với ngưỡng là con số trong một hợp đồng dữ liệu
- Quy tắc mô tả do AI viết: mở đầu bằng `[AI, chưa duyệt]`, không tính là có mô tả cho tới khi steward của bộ dữ liệu đọc lại, xóa nhãn và ghi tên người duyệt cùng ngày duyệt
- Luồng duyệt thuật ngữ (ai đề xuất, ai duyệt, trạng thái nào): steward đề xuất (Nháp) → owner nghiệp vụ góp ý trong 5 ngày làm việc (Chờ duyệt) → người duyệt đúng tầng ký (Đã duyệt): thuật ngữ dùng chung nhiều khối do Chủ tịch hội đồng dữ liệu ký, thuật ngữ một khối do trưởng khối đó ký → bản cũ chuyển Hết hiệu lực khi có phiên bản mới
- Nhịp rà lại catalog và glossary: steward rà catalog hằng tháng; rà glossary hằng quý; rà ngay trong 2 ngày làm việc khi có thay đổi schema hoặc đơn vị theo hợp đồng dữ liệu
- Chỉ số này có thể bị "làm đẹp" thế nào, và nhóm chặn bằng cách nào: điền owner chung chung hoặc dán mô tả AI để đủ độ phủ; chặn bằng `labkit` (không cho custodian làm owner, nhãn AI không tính), mỗi tháng Chủ tịch hội đồng dữ liệu chọn ngẫu nhiên 5 dòng để kiểm tra owner và mô tả, và theo dõi thêm chỉ số CDE có quy tắc chất lượng

## Lineage và chất lượng dữ liệu

- Owner chương trình chất lượng dữ liệu (chức danh): Chủ tịch hội đồng dữ liệu (Trưởng văn phòng governance). Theo sơ đồ governance Ngày 2, hội đồng đặt chính sách và tiêu chuẩn; owner từng CDE là Trưởng khối Vận hành (bảng chuyến đi) và Trưởng khối Tài chính (bảng thanh toán).
- CDE trọng yếu và số quy tắc của mỗi CDE (theo `capstone/chat-luong/quy-tac-cde.md`): `chuyen_di.gia_cuoc_vnd` 3 quy tắc (DQ-R01, R02, R10); `chuyen_di.trang_thai` 2 (DQ-R03, R04); `chuyen_di.tai_xe_id` 2 (DQ-R05, R06); `chuyen_di.kenh` 1 (DQ-R07); `thanh_toan.don_vi` 1 (DQ-R08); `thanh_toan.so_tien` 1 (DQ-R09); cột thời gian và mã chuyến 4 (DQ-R11 đến R14). Tổng 14 quy tắc, phủ đủ sáu chiều.
- Mức sự cố 1/2/3 và SLA khoanh vùng (theo `capstone/chat-luong/sla.csv`): mức 1 khoanh vùng trong 4 giờ (sai doanh thu, đối soát hay thưởng tài xế đang dùng ngay); mức 2 trong 24 giờ (lệch báo cáo hay đặc trưng mô hình, có thể cách ly); mức 3 trong 72 giờ (trễ nhẹ, không đổi kết quả báo cáo).
- Quy tắc nào chặn pipeline, quy tắc nào chỉ cảnh báo, và vì sao: chặn với DQ-R03, R08, R10, R11, vì chúng làm sai thẳng doanh thu trên dashboard (chuyến biến mất, tiền nghìn đồng cộng như đồng, chuyến đếm đôi). Cách ly với DQ-R01, R02, R05, R09, R13, vì lỗi chỉ ở vài dòng và phần còn lại vẫn đáng tin. Chỉ cảnh báo với DQ-R04, R06, R07, R12, R14, vì chúng làm lệch ít, sửa sau được, và chặn chúng sẽ làm dừng pipeline quá thường xuyên.
- Lineage cột và thay đổi nguồn nguy hiểm nhất ([`capstone/chat-luong/lineage-cot.md`](../chat-luong/lineage-cot.md)): nguồn đổi đơn vị `thanh_toan.so_tien` sang nghìn đồng. `don_vi` không có cạnh nào tới bước 3 nên lỗi đi thẳng vào `doanh_thu_theo_kenh.doanh_thu_vnd`. Thứ hai là giá trị mới của `trang_thai`: cạnh FILTER ở bước 1 làm chuyến biến mất khỏi doanh thu mà không báo lỗi.
- Hợp đồng với bên cung cấp: báo trước 14 ngày khi đổi kiểu hoặc đơn vị, cùng mốc với hợp đồng `chuyen_di` của Ngày 3 ([`capstone/chat-luong/hop-dong-chat-luong.md`](../chat-luong/hop-dong-chat-luong.md)).
- Chi phí một lỗi theo quy tắc 1-10-100 (phòng ngừa, sửa, để lọt), lấy sự cố DQ-1 tuần 48 (15 thanh toán HK02 theo nghìn đồng): **phòng ngừa** khoảng 1 giờ công để thêm DQ-R08 và điều khoản đơn vị vào hợp đồng; **sửa sau khi vào kho** khoảng 10 giờ công (khoanh vùng, đối soát lại với HK02, chạy lại doanh thu cả tuần); **để lọt tới quyết định** khoảng 100 giờ công cộng chi phí kinh doanh: dashboard báo kênh đối tác thiếu khoảng 1,5 triệu đồng (khoảng 19%) mỗi tuần, có thể dẫn tới cắt ngân sách hay hoa hồng sai với đối tác đang tốt.
- Kết quả do trợ lý AI nháp được duyệt thế nào (skill `caseco-dq-rule`, `caseco-dq-incident`): mọi thẻ quy tắc, ngưỡng và mục nhật ký do AI nháp đều ghi dòng **Nguồn:** và ngưỡng đánh dấu "đề xuất". Owner của CDE duyệt ngưỡng, Steward dữ liệu chuyến đi soát định nghĩa và cách đo; người viết bài và một thành viên khác duyệt chéo trước khi merge vào `main`. AI không được chọn owner và không được đóng sự cố.
- Nhịp rà quy tắc và ngưỡng: quy tắc chạy mỗi ngày lúc 06:00 trước bước 1. Rà ngưỡng và tỷ lệ báo động giả mỗi tháng cùng các owner. Rà ngay khi có sự cố mức 1 hoặc khi bên cung cấp báo thay đổi theo hợp đồng.

## Bảo vệ dữ liệu cá nhân

Điền ở Ngày 6.

## Vòng đời và lưu giữ

Điền ở Ngày 8.
