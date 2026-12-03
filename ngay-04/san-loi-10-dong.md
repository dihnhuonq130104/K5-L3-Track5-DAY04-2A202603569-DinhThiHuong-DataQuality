# Phiếu săn lỗi · 10 dòng · Chu trình 1 · 2A202603569 Đinh Thị Hường

> File: `du-lieu/chuyen_di_10_dong.csv`. Làm theo cặp trong 8 phút, rồi đổi phiếu với cặp bên cạnh để chấm chéo.
> Mỗi dòng ghi đúng một trong ba chữ: **Lỗi** (chắc chắn sai theo một quy tắc đã biết), **Nghi vấn** (bất thường, cần nghiệp vụ xác nhận), **Sạch**.
> Dòng Lỗi hoặc Nghi vấn ghi một trong sáu chiều: Chính xác, Đầy đủ, Nhất quán, Kịp thời, Duy nhất, Hợp lệ. Bằng chứng là cột và giá trị cụ thể, không viết "trông lạ".
> Cột "Phe thấy đau nhất" ghi Marketing, Tài chính hoặc Data Science: lỗi này làm hỏng quyết định của ai.

| Dòng | Chuyến | Lỗi hay nghi vấn | Chiều | Bằng chứng | Phe thấy đau nhất |
|---|---|---|---|---|---|
| 1 | CX1001 | Sạch | — | Đủ cột, `kenh = ung_dung`, kết thúc 08:31 sau đặt 08:02, giá 64000, ghi nhận sau kết thúc 1 phút | — |
| 2 | CX1002 | Lỗi | Đầy đủ | Chuyến `hoan_thanh` nhưng `gia_cuoc_vnd` trống: doanh thu chuyến này mất khỏi báo cáo | Tài chính |
| 3 | CX1003 | Lỗi | Hợp lệ | `kenh = 'Doi tac'` ngoài miền {`ung_dung`, `doi_tac`, `doanh_nghiep`}: GROUP BY kenh tách thành một kênh lạ | Marketing |
| 4 | CX1004 | Lỗi | Nhất quán | `ket_thuc_luc` 08:05 trước `dat_luc` 08:20 cùng ngày: thời lượng chuyến âm | Data Science |
| 5 | CX1005 | Lỗi | Kịp thời | `ghi_nhan_luc` 2026-11-25 10:15, trễ khoảng 73 giờ sau `ket_thuc_luc` 2026-11-22 09:01 (bản ghi đúng hạn ở dòng 6 lúc 09:02) | Tài chính |
| 6 | CX1005 | Lỗi | Duy nhất | `chuyen_id` CX1005 xuất hiện hai lần (dòng 5 và 6), cùng tài xế, cùng giờ, cùng giá 112000: doanh thu bị đếm đôi | Tài chính |
| 7 | CX1007 | Lỗi | Chính xác | `gia_cuoc_vnd = 47` cho chuyến hoàn thành 22 phút, không khuyến mãi; các chuyến khác 39.000–112.000 nên gần như chắc chắn ghi theo nghìn đồng (nguyên nhân cần Tài chính xác nhận với đối tác) | Tài chính |
| 8 | CX1008 | Lỗi | Duy nhất | `tai_xe_id = TX0023-B` không đúng mẫu `TX` + 4 số; TX0023 đã có ở dòng 2: một tài xế bị đăng ký hai mã | Data Science |
| 9 | CX1009 | Lỗi | Hợp lệ | `ket_thuc_luc = 2026-12-22 09:05`, ở tương lai so với `ghi_nhan_luc` 2026-11-22 09:06 (sai tháng): chuyến bị tính vào doanh thu tháng 12 | Tài chính |
| 10 | CX1010 | Lỗi | Hợp lệ | `gia_cuoc_vnd = -45000`: giá cước không thể âm (hoàn tiền phải nằm ở bảng thanh toán) | Tài chính |

**Cặp chấm chéo là:** Không có. Bài làm cá nhân nên không chấm chéo với cặp khác; thay vào đó đã đối chiếu với đầu ra của `scripts/profile.py` trên cùng file.
**Một dòng hai cặp ghi khác nhau, và nhóm chốt thế nào:** Không có cặp thứ hai. Dòng dễ ghi khác nhau nhất là dòng 7 (giá 47): có thể ghi Nghi vấn vì "có lẽ là nghìn đồng". Tôi chốt **Lỗi · Chính xác**, vì không chuyến hoàn thành nào giá 47 đồng; phần còn nghi vấn chỉ là *nguyên nhân* (đơn vị nghìn đồng), ghi vào bằng chứng để owner xác nhận.
