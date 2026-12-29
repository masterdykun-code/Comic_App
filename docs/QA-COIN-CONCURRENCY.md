# Kiểm thử đồng thời ví Coin và chương VIP

Bổ sung kịch bản race condition, giá thay đổi và kiểm tra bất biến giao dịch cho [coins-vip](../backend/docs/coins-vip.md). Chạy trên DB test với Coin giả lập, không dùng tài khoản thực.

## Chuẩn bị
Tạo tài khoản A và B, chương VIP giá P, ghi số dư ban đầu B0 và danh sách giao dịch (GET /api/me/coins). Chỉ sử dụng các endpoint đã mô tả trong [API overview](API-OVERVIEW.md), gửi token riêng từng người.

| ID | Tình huống | Bất biến cần kiểm tra |
| --- | --- | --- |
| CO-01 | Gửi hai POST /api/chapters/:id/unlock đồng thời, cùng user và expectedCoinPrice=P | Tối đa một lần trừ P, một quyền mở khóa; số dư cuối B0-P nếu mở khóa thành công. |
| CO-02 | Giá đã đổi sau khi đọc /api/chapters/:id/access, gửi expectedCoinPrice cũ | Không trừ theo giá cũ; client cần lấy lại giá trước khi thử. |
| CO-03 | Đồng thời mở hai chương với tổng giá vượt B0 | Không âm số dư; chỉ các giao dịch đủ tiền được phép hoàn tất. |
| CO-04 | Gửi hai POST /api/me/coins/check-in gần như cùng lúc | Điểm danh cùng ngày chỉ được thưởng hợp lệ một lần. |
| CO-05 | Gửi lại POST /api/me/coins/missions/READ_THREE/claim khi đã nhận | Không cộng thưởng hai lần cho cùng lượt đủ điều kiện. |
| CO-06 | A đã mở chương; B gọi GET /api/chapters/:id/access | Quyền mở khóa của A không chuyển cho B. |

Ghi status từng request, balance trước/sau, số giao dịch và quyền đọc. Không giả định thứ tự phản hồi của request song song. Kết quả để trống cho đến khi QA chạy trên PostgreSQL test.
