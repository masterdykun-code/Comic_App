# Kiểm thử tích hợp Backend với Mobile và Admin Web

Phạm vi: hợp đồng HTTP, trạng thái lỗi, cập nhật dữ liệu qua các client. Tham chiếu [API overview](API-OVERVIEW.md), [mobile/INTEGRATION.md](../mobile/INTEGRATION.md) và [E2E Admin](../admin-web/E2E-INTEGRATION.md).

## Chuẩn bị
Dùng DB test, Backend cổng 4000; Admin Web và Mobile được cấu hình base URL cùng môi trường. Tạo một USER và một ADMIN test. Không ghi lại token vào ảnh hoặc log.

| ID | Thao tác tích hợp | Kỳ vọng |
| --- | --- | --- |
| IT-01 | Gọi GET /api/health từ máy phát triển; mở app và danh sách truyện | API phản hồi; Mobile lấy dữ liệu đúng môi trường. |
| IT-02 | Admin xuất bản truyện/chương test; Mobile tải lại danh sách | Nội dung mới xuất hiện sau khi refresh, đúng ID. |
| IT-03 | USER lưu tiến độ, mở lại truyện trên Mobile | GET /api/me/reading-progress/:storyId phản ánh vị trí đã ghi. |
| IT-04 | Gửi body/query sai kiểu ở API test | 400 INVALID_BODY hoặc INVALID_QUERY; client hiển thị lỗi hợp lý. |
| IT-05 | Token hết hạn hoặc không có token tại API cá nhân | 401; ứng dụng xử lý phiên thay vì báo thành công. |
| IT-06 | USER truy cập chức năng chỉ ADMIN | 403; không thực hiện thao tác. |
| IT-07 | Truy cập ID truyện không tồn tại | 404; client có trạng thái không tìm thấy. |
| IT-08 | Ngắt kết nối Backend cục bộ ở môi trường test rồi khôi phục | Client không crash, hiển thị lỗi mạng và có thể tải lại dữ liệu. |

Biểu mẫu ghi nhận: commit SHA | môi trường | test ID | status/mã lỗi | kỳ vọng | thực tế | PASS/FAIL | ảnh/log đã che dữ liệu. Không xác nhận đã pass nếu chưa chạy.
