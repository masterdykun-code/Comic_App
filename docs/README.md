# Chỉ mục tài liệu

Điểm bắt đầu là [README.md](../README.md) ở thư mục gốc: hướng dẫn cài đặt và
chạy ba phần `backend`, `admin-web`, `mobile`. Trang này liệt kê toàn bộ tài
liệu còn lại để tra cứu nhanh.

## Quy trình làm việc

| Tài liệu | Nội dung |
| --- | --- |
| [CONTRIBUTING.md](../CONTRIBUTING.md) | Quy ước nhánh, thông điệp commit, kiểm tra trước khi commit, pull request |
| [QA-CHECKLIST.md](QA-CHECKLIST.md) | Checklist kiểm thử thủ công trước khi demo hoặc tạo pull request |

## Kiến trúc và dữ liệu

| Tài liệu | Nội dung |
| --- | --- |
| [DATABASE.md](DATABASE.md) | Sơ đồ quan hệ, danh sách bảng và quy ước dữ liệu |
| [backend/prisma/schema.prisma](../backend/prisma/schema.prisma) | Nguồn chuẩn của schema Prisma |
| [backend/docs/postgres-integration.md](../backend/docs/postgres-integration.md) | Kiểm thử tích hợp PostgreSQL trên database riêng |
| [backend/docs/sql/create-webnovel-tables.sql](../backend/docs/sql/create-webnovel-tables.sql) | Script SQL tham chiếu khi tạo database |

## API backend

| Tài liệu | Nội dung |
| --- | --- |
| [API-OVERVIEW.md](API-OVERVIEW.md) | Bảng tổng hợp endpoint theo nhóm chức năng |
| [authentication.md](../backend/docs/authentication.md) | Đăng ký, đăng nhập, refresh token, phiên |
| [change-password.md](../backend/docs/change-password.md) | Đổi mật khẩu |
| [password-recovery.md](../backend/docs/password-recovery.md) | Quên và đặt lại mật khẩu qua email |
| [admin-bootstrap.md](../backend/docs/admin-bootstrap.md) | Tạo tài khoản ADMIN đầu tiên |
| [admin-users-dashboard.md](../backend/docs/admin-users-dashboard.md) | Quản lý người dùng và dashboard quản trị |
| [stories.md](../backend/docs/stories.md) | Module truyện |
| [story-lifecycle.md](../backend/docs/story-lifecycle.md) | Xuất bản, ẩn và xóa truyện |
| [chapters.md](../backend/docs/chapters.md) | Chương và trang truyện |
| [admin-catalog.md](../backend/docs/admin-catalog.md) | Thể loại và kiểm duyệt bình luận |
| [uploads.md](../backend/docs/uploads.md) | Upload ảnh bìa và trang chương qua Cloudinary |
| [epub-import.md](../backend/docs/epub-import.md) | Nhập truyện chữ từ EPUB |
| [reading.md](../backend/docs/reading.md) | Yêu thích, tiến độ đọc, lịch sử đọc, bookmark |
| [feedback.md](../backend/docs/feedback.md) | Đánh giá và bình luận |
| [rankings.md](../backend/docs/rankings.md) | Bảng xếp hạng truyện |
| [coins-vip.md](../backend/docs/coins-vip.md) | Ví Coin và mở khóa chương VIP |

## Admin Web

| Tài liệu | Nội dung |
| --- | --- |
| [admin-web/README.md](../admin-web/README.md) | Cài đặt và chạy giao diện quản trị |
| [admin-web/CATALOG.md](../admin-web/CATALOG.md) | Quản lý danh mục |
| [admin-web/STORIES.md](../admin-web/STORIES.md) | Quản lý truyện |
| [admin-web/CHAPTERS.md](../admin-web/CHAPTERS.md) | Quản lý chương |
| [admin-web/E2E-INTEGRATION.md](../admin-web/E2E-INTEGRATION.md) | Kiểm thử end-to-end |

## Mobile

| Tài liệu | Nội dung |
| --- | --- |
| [mobile/README.md](../mobile/README.md) | Cài đặt và chạy ứng dụng đọc |
| [mobile/INTEGRATION.md](../mobile/INTEGRATION.md) | Kết nối ứng dụng với API |
| [mobile/AUTH-LIBRARY.md](../mobile/AUTH-LIBRARY.md) | Thư viện xác thực phía ứng dụng |
| [mobile/STORIES.md](../mobile/STORIES.md) | Màn hình truyện |
| [mobile/READER.md](../mobile/READER.md) | Trình đọc chữ và truyện tranh |
| [mobile/FEEDBACK-PROFILE.md](../mobile/FEEDBACK-PROFILE.md) | Đánh giá, bình luận và trang cá nhân |
| [mobile/U05-READER-SETTINGS.md](../mobile/U05-READER-SETTINGS.md) | Cài đặt trình đọc |
| [mobile/U06-COMIC-SETTINGS.md](../mobile/U06-COMIC-SETTINGS.md) | Cài đặt đọc truyện tranh |
| [mobile/U08-BOOKMARKS.md](../mobile/U08-BOOKMARKS.md) | Đánh dấu trang |
| [mobile/ANDROID-NATIVE.md](../mobile/ANDROID-NATIVE.md) | Phần Android native |
| [mobile/ANDROID-DEMO.md](../mobile/ANDROID-DEMO.md) | Chuẩn bị bản demo trên Android |
| [mobile/APK-BUILD-PLAN.md](../mobile/APK-BUILD-PLAN.md) | Kế hoạch đóng gói APK |
| [mobile/NETWORK-DIAGNOSTICS.md](../mobile/NETWORK-DIAGNOSTICS.md) | Chẩn đoán lỗi kết nối mạng |

## Kế hoạch và nghiên cứu

| Tài liệu | Nội dung |
| --- | --- |
| [COMIC-API-RESEARCH.md](../COMIC-API-RESEARCH.md) | Khảo sát nguồn dữ liệu truyện tranh |
| [OTRUYEN-INTEGRATION-PLAN.md](../OTRUYEN-INTEGRATION-PLAN.md) | Kế hoạch tích hợp nguồn OTruyen |
| [FEATURE-IMPLEMENTATION-PLAN.md](../FEATURE-IMPLEMENTATION-PLAN.md) | Kế hoạch triển khai tính năng |

## Quy ước

- Tài liệu dùng chung đặt trong `docs/`, tài liệu theo module đặt cạnh module đó
  (`backend/docs`, `admin-web/*.md`, `mobile/*.md`).
- Tên tệp viết hoa, phân tách bằng dấu gạch ngang, ví dụ `QA-CHECKLIST.md`.
- Mỗi tài liệu mở đầu bằng một tiêu đề cấp 1 và một đoạn nêu phạm vi.
- Khi hành vi API hoặc cách chạy thay đổi, cập nhật tài liệu tương ứng trong
  cùng lần thay đổi mã nguồn.
