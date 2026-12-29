# Kiểm thử phiên xác thực và phân quyền

Bổ sung ca kiểm thử âm và vòng đời phiên cho [authentication](../backend/docs/authentication.md) và [API overview](API-OVERVIEW.md). Chỉ chạy với tài khoản test.

| ID | Request/kịch bản | Kỳ vọng |
| --- | --- | --- |
| AU-01 | POST /api/auth/register với dữ liệu hợp lệ, sau đó POST /api/auth/login | Đăng nhập nhận access token và refresh token; không trả mật khẩu. |
| AU-02 | POST /api/auth/login sai thông tin | Từ chối, không cấp token; không ghi mật khẩu vào log. |
| AU-03 | GET /api/auth/me không token hoặc token hết hạn | 401 UNAUTHORIZED. |
| AU-04 | GET /api/admin/users dùng token USER | 403 FORBIDDEN; không lộ dữ liệu danh sách. |
| AU-05 | GET /api/admin/users dùng token ADMIN hợp lệ | Có thể đọc danh sách theo quyền ADMIN. |
| AU-06 | POST /api/auth/refresh với refresh token hợp lệ | Có access token mới; gọi /api/auth/me kiểm tra lại phiên. |
| AU-07 | POST /api/auth/logout, rồi thử refresh bằng token phiên đó | Phiên đã thu hồi không thể refresh. |
| AU-08 | PATCH /api/auth/me với trường không thuộc hồ sơ | Từ chối input không hợp lệ; không tự nâng vai trò. |

Ghi status, mã lỗi và hành vi thực tế; token chỉ giữ cục bộ, không đưa vào ảnh/log/PR. Không thử lặp vượt rate limit trên môi trường chung. Trạng thái: chưa chạy, chờ QA xác nhận.
