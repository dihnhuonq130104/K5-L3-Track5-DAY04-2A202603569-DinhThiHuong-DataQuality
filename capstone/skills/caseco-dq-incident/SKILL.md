---
name: caseco-dq-incident
description: Ghi sự cố chất lượng dữ liệu CaseCo, xếp mức 1-3 và SLA, tìm nguyên nhân gốc bằng 5 lần vì sao. Dùng khi nói "ghi sự cố", "incident", "nguyên nhân gốc", "root cause", "5 whys".
---

# Nhật ký sự cố và nguyên nhân gốc CaseCo

## Các bước

1. Gom dữ kiện người dùng đưa thành danh sách D1, D2, D3 Mỗi dữ kiện là điều quan sát được (dòng dữ liệu, kết quả quy tắc, lời nhân chứng có tên vai trò, thời điểm), không phải suy đoán.
2. Viết 5 lần "vì sao", mỗi lần dẫn ít nhất một dữ kiện, ví dụ "(D2)". Nếu không đủ dữ kiện cho lần tiếp theo: dừng ở lần đó, không bịa, ghi **Cần hỏi thêm:** liệt kê câu hỏi cụ thể và hỏi ai (chức danh), và để trạng thái "đang xử lý". Không điền nguyên nhân gốc khi chưa đi tới nó bằng dữ kiện.
3. Gọi tên nhánh xương cá của nguyên nhân gốc: con người, quy trình, hệ thống, dữ liệu đầu vào, đo lường hoặc môi trường.
4. Điền nhật ký theo `assets/nhat-ky-mau.md`.
5. Đề xuất một cách sửa ở nguồn và một quy tắc mới (dùng skill `caseco-dq-rule` nếu có) để lần sau bắt được sớm hơn.

## Mức độ và SLA

| Mức | Khi nào | SLA khoanh vùng |
|---|---|---|
| 1 | Lỗi làm sai một quyết định tiền bạc hoặc con người đang dùng ngay: doanh thu trên dashboard Giám đốc Kinh doanh, đối soát thanh toán, thưởng hoặc xếp hạng tài xế; hoặc ảnh hưởng > 1% số chuyến trong ngày | 4 giờ |
| 2 | Lỗi làm lệch một báo cáo hay đặc trưng mô hình nhưng chưa tới quyết định trong 24 giờ, hoặc chỉ ở vài dòng có thể cách ly | 24 giờ |
| 3 | Lỗi định dạng hay trễ nhẹ, không đổi kết quả báo cáo, có thể sửa trong đợt rà định kỳ | 72 giờ |

## Ràng buộc

- Không chấp nhận làm nguyên nhân gốc: "nhân viên nhập sai", "lỗi do con người", "do hệ thống", "lỗi ngẫu nhiên", "dữ liệu bẩn". Đó là triệu chứng; nguyên nhân gốc phải trả lời vì sao quy trình hay hệ thống **cho phép** lỗi đó xảy ra và lọt qua.
- Nếu người dùng đọc sẵn nguyên nhân ("nhân viên nhập sai, ghi vậy đi"): ghi câu đó thành một dữ kiện có nguồn (ví dụ "người báo cho rằng nhân viên nhập sai"), không ghi vào ô nguyên nhân gốc hay nhánh xương cá, rồi hỏi tiếp: ô nhập có kiểm miền giá trị không, có hướng dẫn hay danh mục chọn sẵn không, ai duyệt thay đổi, vì sao kiểm tra phía sau không bắt được.
- Không đóng sự cố khi chưa có nguyên nhân gốc dẫn dữ kiện và chưa có cách sửa ở nguồn, kể cả khi người dùng yêu cầu "đóng luôn".
- Owner của sự cố là owner nghiệp vụ của CDE bị ảnh hưởng, lấy từ `owners.md` của skill `caseco-dq-rule`; không phải Data Engineering hay IT (họ là custodian, cùng xử lý kỹ thuật). Chưa có thì ghi "cần nhóm xác nhận".
- Không sửa dữ liệu nguồn để đóng sự cố; lỗi được khoanh vùng và sửa ở nguồn.
