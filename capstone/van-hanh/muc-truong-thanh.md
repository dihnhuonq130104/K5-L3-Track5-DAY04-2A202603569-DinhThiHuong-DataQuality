# Mức trưởng thành governance của CaseCo · 2A202603569 Đinh Thị Hường

> Chép điểm nhóm đã chấm ở Ngày 2 rồi cập nhật dòng **Chất lượng dữ liệu** theo [handout 10](../../docs/handouts/10-lineage-va-quy-tac-sql.md). Điểm 1–5. Mọi điểm từ 2 trở lên phải có bằng chứng là **đường dẫn tới một file trong repo** ("cho tôi xem"). Ngày 4 kiểm bằng chứng của dòng Chất lượng dữ liệu trong repo này (mốc --ngay-5); các dòng khác ghi đường dẫn ở repo Ngày 2 hoặc Ngày 3.

| Chiều | Điểm (1–5) | Bằng chứng (đường dẫn file) | Bước tiếp theo |
|---|---|---|---|
| Vai trò | 2 | repo Ngày 2 `K5-L3-Track5-DAY02-TapDoanBaChan-GovernanceCouncil`: `capstone/van-hanh/raci.md`; repo này: `capstone/skills/caseco-dq-rule/references/owners.md` | Ghi owner, steward, custodian cho mọi bảng dùng chung (còn thiếu steward chính thức của bảng thanh toán) |
| Cơ quan và quyết định | 2 | repo Ngày 2 `K5-L3-Track5-DAY02-TapDoanBaChan-GovernanceCouncil`: `capstone/van-hanh/so-do-governance.md`, `capstone/quyet-dinh/0002-sms-khuyen-mai-theo-tuyen.md` | Đưa quy chế 4 tầng cho ban chỉ đạo ban hành |
| Chính sách và tiêu chuẩn | 2 | repo Ngày 2 `K5-L3-Track5-DAY02-TapDoanBaChan-GovernanceCouncil`: `capstone/chinh-sach/chinh-sach-su-dung-du-lieu-chuyen-di.md`, `capstone/chinh-sach/tieu-chuan-so-dien-thoai.md` | Hội đồng duyệt, ban chỉ đạo ban hành, rồi đo tuân thủ |
| Metadata và glossary | 4 | repo Ngày 3 `K5-L3-Track5-DAY03-BonuMotnam-MetadataCatalog`: `capstone/catalog/README.md`, `capstone/thuat-ngu.md`, `capstone/catalog/lineage-doanh-thu-theo-kenh.md`, `capstone/catalog/hop-dong-chuyen-di.md`, `capstone/van-hanh/charter-v0.md` | Đo số lượt dùng catalog và kiểm hợp đồng `chuyen_di` tự động mỗi đêm để lên mức 5 |
| Chất lượng dữ liệu | 4 | `capstone/chat-luong/dq_rules.sql`, `capstone/chat-luong/sla.csv`, `ngay-04/nhat-ky-su-co.md`, `capstone/chat-luong/lineage-cot.md`, `capstone/chat-luong/hop-dong-chat-luong.md` | Đưa `dq_rules.sql` vào lịch chạy tự động 06:00 trước bước 1 và theo dõi số sự cố theo tháng để lên mức 5 |
| Bảo vệ dữ liệu cá nhân | 2 | repo Ngày 2 `K5-L3-Track5-DAY02-TapDoanBaChan-GovernanceCouncil`: `capstone/quyet-dinh/0003-chia-se-doi-tac-bao-hiem.md` | DPO lập hồ sơ đánh giá tác động theo Điều 21 |

Chiều nhóm muốn nâng trước khi hết khóa, và vì sao: **Chính sách và tiêu chuẩn**, từ 2 lên 3 (giữ như Ngày 2). Bài học Equifax: chính sách có trên giấy mà không ai xác nhận thực thi thì vô dụng. Ngày 4 cho thấy cùng điều đó ở chất lượng dữ liệu: pipeline tuần 48 vẫn chạy xanh dù doanh thu kênh đối tác thiếu khoảng 19%, cho tới khi có quy tắc đo được và người đọc kết quả.
