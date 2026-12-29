# Runbook kiểm tra khởi động Backend

Mục tiêu: phân biệt lỗi cấu hình, lỗi kết nối cơ sở dữ liệu và lỗi API trước khi demo. Tham chiếu [README](../README.md) và [kiểm thử PostgreSQL](../backend/docs/postgres-integration.md).

## Kiểm tra theo thứ tự
1. Trong backend, chạy npm ci, kiểm tra .env đã cấu hình DATABASE_URL và JWT_SECRET; không đổi hoặc đưa secret vào Git.
2. Kiểm tra PostgreSQL đang chạy và database đích đúng môi trường. Chạy npx prisma migrate status. Chỉ với DB test mới, áp dụng npx prisma migrate deploy sau khi xác nhận đích.
3. Chạy npm run prisma:generate, npm run typecheck và npm run build; ghi lại mã thoát.
4. Chạy npm run dev, kiểm tra GET http://localhost:4000/api/health bằng curl hoặc trình duyệt.
5. Kiểm tra GET /api/genres để xác minh request thực sự đọc dữ liệu, vì health riêng không đủ chứng minh database sẵn sàng.

| Tình huống | Chẩn đoán |
| --- | --- |
| Không kết nối được cổng 4000 | Kiểm tra tiến trình, cổng và log startup. |
| Health được nhưng truy vấn dữ liệu lỗi | Kiểm tra PostgreSQL, migration và cấu hình kết nối. |
| Typecheck/build thất bại | Không triển khai; lưu thông báo lỗi và commit đang kiểm tra. |
| Mobile không gọi được API | Kiểm tra base URL, mạng LAN hoặc emulator; không dùng localhost của điện thoại để chỉ máy tính. |

Ghi nhận log đã che dữ liệu nhạy cảm, status HTTP và bước tái hiện. Chưa thực thi các bước trong PR tài liệu này.
