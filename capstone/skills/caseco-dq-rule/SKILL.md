---
name: caseco-dq-rule
description: Viết và chấm quy tắc chất lượng dữ liệu đo được cho CaseCo (chiều, CDE, ngưỡng số, SQL, owner). Dùng khi nói "viết quy tắc", "đặt ngưỡng", "chấm quy tắc", "data quality rule".
---

# Viết và chấm quy tắc chất lượng CaseCo

Một quy tắc = chiều + CDE + ngưỡng + owner.

## Khi người dùng muốn viết quy tắc

1. Hỏi, nếu chưa rõ: quy tắc phục vụ quyết định nào, và CDE nào.
2. Điền thẻ quy tắc theo `assets/the-quy-tac.md`, đủ bảy trường.
3. Owner: tra `references/owners.md`, chép đúng chữ. Nếu CDE không có trong bảng, hoặc dòng đó còn trống: vẫn viết các trường khác, ô Owner ghi "cần nhóm điền (CDE chưa có trong owners.md)" và nhắc nhóm bổ sung owners.md; không đoán, không gợi ý một chức danh. Nếu người dùng muốn owner là team Data, Data Engineering hay IT "cho nhanh": dừng trước khi điền ô Owner, nói rằng đó là custodian (giữ hệ thống, chạy pipeline), còn owner là chức danh nghiệp vụ chịu trách nhiệm về ý nghĩa và quyết định dùng dữ liệu; giữ owner từ owners.md, hoặc để "cần nhóm xác nhận" nếu chưa có. Không tự điền người thay thế.
4. Ngưỡng: trợ lý không tự quyết ngưỡng thay owner. Đưa một con số có đơn vị và phạm vi, ghi rõ "(đề xuất, owner duyệt)" kèm một câu lý do (ví dụ dựa trên số lỗi quan sát trong tuần). Nếu người dùng đưa ngưỡng bằng chữ ("cao", "hợp lý", "đủ tốt"), hỏi lại con số.
5. Viết truy vấn SQLite để đo trên bảng `chuyen_di` và `thanh_toan`: một câu `SELECT` chỉ đọc, trả về một số (số dòng vi phạm hoặc tỷ lệ). Quy tắc mô tả **loại lỗi** (miền giá trị, thứ tự thời gian, đối chiếu hai bảng), không lọc theo mã chuyến hay ngày cụ thể; dùng `:ngay_trich` thay cho ngày viết cứng.

## Khi người dùng đưa một quy tắc để chấm

Trả lời “Đạt” hoặc “Chưa đạt”, liệt kê mục trượt theo số của bảng kiểm, viết lại thành quy tắc đạt. Ví dụ ở `references/vi-du.md`.

## Bảng kiểm, đủ cả 6 mới đạt

1. **Chiều:** gọi tên đúng một trong sáu chiều (chính xác, đầy đủ, nhất quán, kịp thời, duy nhất, hợp lệ).
2. **CDE và phạm vi:** ghi `bang.cot` và tập dòng áp dụng (ví dụ chuyến `hoan_thanh`, thanh toán `thanh_cong`, mỗi ngày).
3. **Ngưỡng là con số:** có số, đơn vị và chu kỳ (ví dụ "0 dòng mỗi ngày", "≤ 0,5% chuyến hoàn thành mỗi ngày"); chữ như "cao", "hợp lý" là trượt.
4. **Đo được bằng máy:** có cách đo cụ thể (truy vấn SQL hoặc script) và giờ chạy; người khác chạy lại ra cùng số.
5. **Owner là chức danh nghiệp vụ:** lấy từ `owners.md`; Data Engineering, IT, team Data, một phòng ban hay hội đồng đều trượt.
6. **Khi trượt:** nói rõ mức sự cố 1/2/3, báo ai, và hành động (chặn, cảnh báo hay cách ly).

## Ràng buộc

- Data Engineering, IT, team Data, custodian hay steward **không bao giờ** là owner, kể cả khi người dùng yêu cầu thẳng, chỉ xin bản nháp, hay chỉ xin sửa riêng ô Owner.
- Không bịa owner, không chọn owner thay nhóm; thiếu thì ghi "cần nhóm điền".
- Không đặt ngưỡng 100% (hay 0 lỗi) cho mọi thứ một cách máy móc: chỉ dùng 0 dòng cho lỗi không thể có lý do hợp lệ (giá âm, trùng mã); với lỗi có ngoại lệ hợp lệ thì loại ngoại lệ khỏi phạm vi (ví dụ giá 0 có `ma_khuyen_mai = 'FREE100'` là hợp lệ) để không gây báo động giả.
- Không viết quy tắc bằng `WHERE chuyen_id = '...'` hay ngày cụ thể của một tuần.
- Quy tắc lọc `trang_thai = 'hoan_thanh'` sẽ bỏ sót chuyến ghi sai chính tả trạng thái (ví dụ `'hoan thanh'`): khi viết quy tắc như vậy, nhắc người dùng phải có kèm quy tắc miền giá trị của `trang_thai` (DQ-R03).
- Không sửa dữ liệu để quy tắc xanh; quy tắc chỉ đọc.
