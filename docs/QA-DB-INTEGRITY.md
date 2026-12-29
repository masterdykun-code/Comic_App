# Kiểm thử toàn vẹn dữ liệu PostgreSQL

Bổ sung tiêu chí nghiệm thu cho [schema Prisma](../backend/prisma/schema.prisma) và [sơ đồ dữ liệu](DATABASE.md). Đây là kế hoạch kiểm thử, không phải báo cáo đã chạy.

## Chuẩn bị
- Sử dụng riêng webnovel_test_db theo [hướng dẫn tích hợp PostgreSQL](../backend/docs/postgres-integration.md); kiểm tra DATABASE_URL trỏ đúng DB test trước khi ghi dữ liệu.
- Chạy npx prisma migrate status, sau đó áp dụng migration trên DB test mới theo README gốc; không dùng migrate reset trên DB có dữ liệu.
- Tạo hai tài khoản test, một thể loại, hai truyện và các chương bằng API/admin; ghi lại ID fixture.

## Ca kiểm thử
| ID | Thao tác | Kết quả mong đợi |
| --- | --- | --- |
| DB-01 | Đăng ký trùng email/username | Từ chối trùng, không tạo bản ghi thứ hai (409 ACCOUNT_CONFLICT). |
| DB-02 | Thêm hai chương cùng số trong cùng truyện | Từ chối chương trùng (409 CHAPTER_NUMBER_CONFLICT). |
| DB-03 | Thêm chương cùng số ở truyện khác | Hai chương tồn tại độc lập; ràng buộc theo truyện. |
| DB-04 | Xóa thể loại đang gắn truyện | API từ chối; quan hệ và truyện còn nguyên. |
| DB-05 | Đọc lại tiến độ của hai tài khoản sau khi ghi khác nhau | Không lẫn dữ liệu giữa người dùng. |
| DB-06 | Kiểm tra mở khóa VIP thất bại vì thiếu Coin | Không phát sinh bản ghi mở khóa hay giao dịch trừ tiền. |

Lưu status HTTP, mã lỗi, truy vấn kiểm chứng chỉ đọc và số bản ghi trước/sau (không ghi token/mật khẩu). Dọn fixture test sau khi hoàn thành.
