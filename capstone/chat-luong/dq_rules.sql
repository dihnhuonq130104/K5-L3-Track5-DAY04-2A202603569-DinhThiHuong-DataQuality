-- Quy tắc chất lượng chạy được · CaseCo · 2A202603569 Đinh Thị Hường
-- Mốc: trước buổi Ngày 5. Chạy thử: python3 -m labkit --chay-luat
--
-- Quy ước (handout 10):
--   * Mỗi quy tắc mở đầu bằng MỘT dòng tiêu đề:  -- DQ-R01 | Chiều | bang.cot
--     Chiều là một trong: Chính xác, Đầy đủ, Nhất quán, Kịp thời, Duy nhất, Hợp lệ (và "Hợp lý" nếu cần).
--     Mã và chiều phải trùng thẻ trong quy-tac-cde.md.
--   * Sau tiêu đề là đúng MỘT câu SELECT (hoặc WITH ... SELECT) trả về MỘT số: số dòng vi phạm.
--   * Bảng có sẵn: chuyen_di, thanh_toan (tên cột như file CSV, ô trống là NULL).
--     gia_cuoc_vnd và so_tien là số nguyên; thời điểm là chữ 'YYYY-MM-DD HH:MM'.
--   * :ngay_trich là thời điểm trích dữ liệu ('2026-11-30 06:00'), dùng cho chiều Kịp thời.
--   * Chỉ đọc. Câu INSERT, UPDATE, DELETE, CREATE bị chặn.
--   * Quy tắc phải bắt LOẠI lỗi, không bắt từng mã chuyến. Coach chấm trên một tuần dữ liệu khác mà
--     nhóm không được xem: "WHERE chuyen_id = 'CX48038'" sẽ không bắt được gì ở tuần đó.
--
-- Ví dụ (đã tắt, không được chấm; chữ "VD" đứng trước nên labkit bỏ qua):
-- VD DQ-R00 | Đầy đủ | thanh_toan.chuyen_id
-- SELECT COUNT(*) FROM thanh_toan WHERE chuyen_id IS NULL OR TRIM(chuyen_id) = '';
--
-- Viết quy tắc của nhóm từ dưới dòng này. Xóa chữ "VIẾT TIẾP" khi bắt đầu.

-- DQ-R01 | Hợp lệ | chuyen_di.gia_cuoc_vnd
-- Giá cước không âm: 0 chuyến có gia_cuoc_vnd < 0 mỗi lần trích (đề xuất).
SELECT COUNT(*) FROM chuyen_di
WHERE gia_cuoc_vnd < 0;

-- DQ-R02 | Đầy đủ | chuyen_di.gia_cuoc_vnd
-- Chuyến hoàn thành phải có giá: 0 chuyến hoàn thành thiếu gia_cuoc_vnd mỗi lần trích (đề xuất).
SELECT COUNT(*) FROM chuyen_di
WHERE trang_thai = 'hoan_thanh' AND gia_cuoc_vnd IS NULL;

-- DQ-R03 | Hợp lệ | chuyen_di.trang_thai
-- Trạng thái thuộc danh mục: 0 chuyến có trang_thai ngoài {hoan_thanh, huy} mỗi lần trích (đề xuất).
SELECT COUNT(*) FROM chuyen_di
WHERE trang_thai IS NULL OR trang_thai NOT IN ('hoan_thanh', 'huy');

-- DQ-R04 | Nhất quán | chuyen_di.trang_thai
-- Thanh toán thành công chỉ cho chuyến hoàn thành: 0 thanh toán thành công trỏ tới chuyến không ở trạng thái hoan_thanh mỗi lần trích (đề xuất).
SELECT COUNT(*) FROM thanh_toan AS t
JOIN chuyen_di AS c ON c.chuyen_id = t.chuyen_id
WHERE t.trang_thai = 'thanh_cong'
  AND (c.trang_thai IS NULL OR c.trang_thai <> 'hoan_thanh');

-- DQ-R05 | Đầy đủ | chuyen_di.tai_xe_id
-- Chuyến hoàn thành phải có tài xế: 0 chuyến hoàn thành thiếu tai_xe_id mỗi lần trích (đề xuất).
SELECT COUNT(*) FROM chuyen_di
WHERE trang_thai = 'hoan_thanh' AND (tai_xe_id IS NULL OR TRIM(tai_xe_id) = '');

-- DQ-R06 | Duy nhất | chuyen_di.tai_xe_id
-- Một tài xế chỉ có một mã: 0 chuyến dùng mã tài xế phụ (mã gốc TX + 4 số kèm hậu tố) khi mã gốc cũng có trong bảng, mỗi lần trích (đề xuất).
SELECT COUNT(*) FROM chuyen_di AS a
WHERE a.tai_xe_id IS NOT NULL
  AND NOT (a.tai_xe_id GLOB 'TX[0-9][0-9][0-9][0-9]')
  AND substr(a.tai_xe_id, 1, 6) GLOB 'TX[0-9][0-9][0-9][0-9]'
  AND EXISTS (SELECT 1 FROM chuyen_di AS b WHERE b.tai_xe_id = substr(a.tai_xe_id, 1, 6));

-- DQ-R07 | Hợp lệ | chuyen_di.kenh
-- Kênh thuộc danh mục: 0 chuyến có kenh ngoài {ung_dung, doi_tac, doanh_nghiep} mỗi lần trích (đề xuất).
SELECT COUNT(*) FROM chuyen_di
WHERE kenh IS NULL OR kenh NOT IN ('ung_dung', 'doi_tac', 'doanh_nghiep');

-- DQ-R08 | Hợp lệ | thanh_toan.don_vi
-- Đơn vị thanh toán là VND: 0 thanh toán thành công có don_vi khác VND mỗi lần trích (đề xuất).
SELECT COUNT(*) FROM thanh_toan
WHERE trang_thai = 'thanh_cong' AND (don_vi IS NULL OR don_vi <> 'VND');

-- DQ-R09 | Nhất quán | thanh_toan.so_tien
-- Tiền thu khớp giá cước: 0 thanh toán có so_tien khác gia_cuoc_vnd của chuyến mỗi lần trích (đề xuất).
SELECT COUNT(*) FROM thanh_toan AS t
JOIN chuyen_di AS c ON c.chuyen_id = t.chuyen_id
WHERE t.trang_thai = 'thanh_cong' AND t.don_vi = 'VND'
  AND c.trang_thai = 'hoan_thanh' AND c.gia_cuoc_vnd IS NOT NULL
  AND t.so_tien <> c.gia_cuoc_vnd;

-- DQ-R10 | Chính xác | chuyen_di.gia_cuoc_vnd
-- Giá cước không bị ghi theo nghìn đồng: 0 chuyến hoàn thành có 0 < gia_cuoc_vnd < 1.000 mỗi lần trích (đề xuất).
SELECT COUNT(*) FROM chuyen_di
WHERE trang_thai = 'hoan_thanh' AND gia_cuoc_vnd > 0 AND gia_cuoc_vnd < 1000;

-- DQ-R11 | Duy nhất | chuyen_di.chuyen_id
-- Mã chuyến không trùng: 0 dòng thừa (mã chuyến xuất hiện n lần tính n-1) mỗi lần trích (đề xuất).
SELECT COALESCE(SUM(n - 1), 0) FROM (
  SELECT COUNT(*) AS n FROM chuyen_di GROUP BY chuyen_id HAVING COUNT(*) > 1);

-- DQ-R12 | Kịp thời | chuyen_di.ghi_nhan_luc
-- Chuyến vào kho trong 2 giờ: 0 chuyến có ghi_nhan_luc muộn hơn ket_thuc_luc quá 2 giờ mỗi lần trích (đề xuất; tuần 48 bình thường chậm nhất khoảng 1,5 giờ).
SELECT COUNT(*) FROM chuyen_di
WHERE ket_thuc_luc IS NOT NULL
  AND (julianday(ghi_nhan_luc) - julianday(ket_thuc_luc)) * 24 > 2;

-- DQ-R13 | Hợp lệ | chuyen_di.ket_thuc_luc
-- Không có giờ kết thúc ở tương lai: 0 chuyến có ket_thuc_luc sau thời điểm trích mỗi lần trích (đề xuất).
SELECT COUNT(*) FROM chuyen_di
WHERE ket_thuc_luc > :ngay_trich;

-- DQ-R14 | Nhất quán | chuyen_di.ket_thuc_luc
-- Kết thúc không trước lúc đặt: 0 chuyến có ket_thuc_luc < dat_luc mỗi lần trích (đề xuất).
SELECT COUNT(*) FROM chuyen_di
WHERE ket_thuc_luc IS NOT NULL AND dat_luc IS NOT NULL
  AND ket_thuc_luc < dat_luc;
