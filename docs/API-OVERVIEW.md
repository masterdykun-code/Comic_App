# Tổng hợp API Backend

Bảng tra cứu nhanh toàn bộ endpoint của Backend. Hợp đồng chi tiết của từng
nhóm nằm trong [backend/docs](../backend/docs); trang này chỉ nêu method,
đường dẫn và yêu cầu quyền.

- Base URL khi chạy local: `http://localhost:4000/api`
- Định dạng: JSON, gửi kèm header `Content-Type: application/json`
- Xác thực: `Authorization: Bearer <accessToken>`
- Mọi response đều có trường `success`. Khi lỗi, body có dạng
  `{ "success": false, "message": "...", "error": { "code": "..." } }`.

Cột **Quyền** dùng ba mức:

| Ký hiệu | Ý nghĩa |
| --- | --- |
| Công khai | Không cần đăng nhập |
| Đăng nhập | Cần access token hợp lệ |
| ADMIN | Cần access token của tài khoản vai trò `ADMIN` |

## Health

| Method | Đường dẫn | Quyền | Ghi chú |
| --- | --- | --- | --- |
| GET | `/health` | Công khai | Kiểm tra API đang chạy |

## Xác thực

| Method | Đường dẫn | Quyền | Ghi chú |
| --- | --- | --- | --- |
| POST | `/auth/register` | Công khai | Giới hạn 5 lần/giờ mỗi IP |
| POST | `/auth/login` | Công khai | Trả access token và refresh token |
| POST | `/auth/refresh` | Công khai | Dùng refresh token để lấy access token mới |
| POST | `/auth/logout` | Công khai | Thu hồi phiên theo refresh token |
| GET | `/auth/me` | Đăng nhập | Thông tin tài khoản hiện tại |
| PATCH | `/auth/me` | Đăng nhập | Cập nhật hồ sơ |
| POST | `/auth/change-password` | Đăng nhập | Giới hạn 5 lần |
| POST | `/auth/forgot-password` | Công khai | Gửi mã qua email, tối đa 3 lần/giờ mỗi email |
| POST | `/auth/reset-password` | Công khai | Đặt lại mật khẩu bằng mã |

## Thể loại

| Method | Đường dẫn | Quyền | Ghi chú |
| --- | --- | --- | --- |
| GET | `/genres` | Công khai | Danh sách thể loại |
| GET | `/genres/:id` | Công khai | Chi tiết thể loại |
| GET | `/genres/:id/stories` | Công khai | Truyện theo thể loại, có phân trang |
| POST | `/admin/genres` | ADMIN | Tạo thể loại |
| PATCH | `/admin/genres/:id` | ADMIN | Sửa thể loại |
| DELETE | `/admin/genres/:id` | ADMIN | Xóa thể loại chưa gắn truyện |

## Truyện

| Method | Đường dẫn | Quyền | Ghi chú |
| --- | --- | --- | --- |
| GET | `/stories` | Công khai | Danh sách truyện đã xuất bản, lọc và tìm kiếm qua query |
| GET | `/stories/rankings` | Công khai | Bảng xếp hạng theo `kind=reads\|rating\|updated` (mặc định `reads`), lọc `type` tùy chọn |
| GET | `/stories/:id` | Công khai | Chi tiết truyện |
| POST | `/stories` | ADMIN | Tạo truyện ở trạng thái nháp |
| PATCH | `/stories/:id` | ADMIN | Cập nhật truyện |
| PATCH | `/stories/:id/publish` | ADMIN | Xuất bản truyện |
| GET | `/admin/stories` | ADMIN | Danh sách truyện cho quản trị, gồm cả bản nháp |
| GET | `/admin/stories/:id` | ADMIN | Chi tiết truyện cho quản trị |
| PATCH | `/admin/stories/:id/unpublish` | ADMIN | Ẩn truyện khỏi danh sách công khai |
| DELETE | `/admin/stories/:id` | ADMIN | Xóa truyện |

## Chương

| Method | Đường dẫn | Quyền | Ghi chú |
| --- | --- | --- | --- |
| GET | `/stories/:storyId/chapters` | Công khai | Mục lục chương đã xuất bản |
| GET | `/chapters/:id` | Công khai | Nội dung chương; chương VIP cần mở khóa |
| GET | `/admin/stories/:storyId/chapters` | ADMIN | Mục lục đầy đủ cho quản trị |
| GET | `/admin/chapters/:id` | ADMIN | Chi tiết chương cho quản trị |
| POST | `/admin/stories/:storyId/chapters` | ADMIN | Thêm chương |
| PATCH | `/admin/chapters/:id` | ADMIN | Sửa chương |
| PUT | `/admin/chapters/:id/pages` | ADMIN | Ghi đè danh sách ảnh của chương truyện tranh |
| PATCH | `/admin/chapters/:id/publish` | ADMIN | Xuất bản chương |
| DELETE | `/admin/chapters/:id` | ADMIN | Xóa chương kèm xác nhận và phiên bản hiện tại |

## Coin và chương VIP

| Method | Đường dẫn | Quyền | Ghi chú |
| --- | --- | --- | --- |
| GET | `/chapters/:id/access` | Công khai | Kiểm tra quyền đọc; đăng nhập thì trả thêm trạng thái mở khóa |
| POST | `/chapters/:id/unlock` | Đăng nhập | Mở khóa bằng Coin, phải gửi `expectedCoinPrice` hiện tại |
| GET | `/me/coins` | Đăng nhập | Số dư và lịch sử giao dịch, có phân trang |
| GET | `/me/coins/tasks` | Đăng nhập | Danh sách nhiệm vụ nhận Coin |
| POST | `/me/coins/check-in` | Đăng nhập | Điểm danh nhận Coin trong ngày |
| POST | `/me/coins/missions/:kind/claim` | Đăng nhập | Nhận thưởng nhiệm vụ; `kind` là `READ_THREE`, `READ_TEN`, `FAVORITE` hoặc `BOOKMARK` |

## Thư viện cá nhân

Tất cả endpoint dưới đây cần đăng nhập và chỉ trả dữ liệu của chính người dùng.

| Method | Đường dẫn | Ghi chú |
| --- | --- | --- |
| GET | `/me/favorites` | Danh sách truyện yêu thích |
| POST | `/me/favorites` | Thêm truyện yêu thích |
| DELETE | `/me/favorites/:storyId` | Bỏ yêu thích |
| GET | `/me/reading-progress` | Tiến độ đọc gần đây |
| GET | `/me/reading-progress/:storyId` | Tiến độ của một truyện |
| PUT | `/me/reading-progress/:storyId` | Ghi nhận vị trí đọc |
| GET | `/me/reading-history` | Lịch sử đọc, có phân trang |
| POST | `/me/reading-history` | Ghi nhận một lượt đọc |
| DELETE | `/me/reading-history` | Xóa lịch sử đọc của tài khoản |
| GET | `/me/bookmarks` | Danh sách đánh dấu trang |
| POST | `/me/bookmarks` | Tạo đánh dấu trang |
| GET | `/me/bookmarks/:id` | Mở một đánh dấu trang |
| DELETE | `/me/bookmarks/:id` | Xóa đánh dấu trang |

## Đánh giá và bình luận

| Method | Đường dẫn | Quyền | Ghi chú |
| --- | --- | --- | --- |
| GET | `/stories/:storyId/comments` | Công khai | Bình luận gốc, sắp xếp mới nhất |
| GET | `/comments/:id/replies` | Công khai | Trả lời của một bình luận |
| POST | `/stories/:storyId/comments` | Đăng nhập | Gửi bình luận gốc kèm `score` 1–5 hoặc trả lời, có giới hạn tần suất |
| PATCH | `/comments/:id` | Đăng nhập | Không hỗ trợ sửa; luôn trả 403 `FEEDBACK_IMMUTABLE` |
| DELETE | `/comments/:id` | Đăng nhập | Không hỗ trợ xóa; luôn trả 403 `FEEDBACK_IMMUTABLE` |
| GET | `/stories/:storyId/ratings` | Công khai | Đánh giá của truyện và tổng hợp điểm từ bình luận gốc |
| PUT | `/stories/:storyId/my-rating` | Đăng nhập | Không hỗ trợ; trả 403 `USE_RATED_COMMENTS`, hãy gửi bình luận có `score` |
| DELETE | `/stories/:storyId/my-rating` | Đăng nhập | Không hỗ trợ xóa; luôn trả 403 `FEEDBACK_IMMUTABLE` |

## Quản trị người dùng và kiểm duyệt

| Method | Đường dẫn | Quyền | Ghi chú |
| --- | --- | --- | --- |
| GET | `/admin/users` | ADMIN | Danh sách người dùng, lọc theo vai trò và trạng thái |
| GET | `/admin/users/:id` | ADMIN | Chi tiết người dùng |
| PATCH | `/admin/users/:id/status` | ADMIN | Khóa hoặc mở khóa tài khoản |
| GET | `/admin/dashboard` | ADMIN | Số liệu tổng quan |
| GET | `/admin/comments` | ADMIN | Danh sách bình luận cần kiểm duyệt |
| PATCH | `/admin/comments/:id/moderate` | ADMIN | Ẩn hoặc hiện bình luận |

## Upload và nhập EPUB

| Method | Đường dẫn | Quyền | Ghi chú |
| --- | --- | --- | --- |
| POST | `/uploads/avatar` | Đăng nhập | Upload ảnh đại diện của chính người dùng |
| POST | `/admin/uploads/cover` | ADMIN | Upload ảnh bìa lên Cloudinary |
| POST | `/admin/uploads/chapter-pages` | ADMIN | Upload ảnh trang chương |
| POST | `/admin/epub-imports/preview` | ADMIN | Phân tích EPUB, trả bản xem trước |
| GET | `/admin/epub-imports/:id` | ADMIN | Trạng thái phiên nhập |
| POST | `/admin/epub-imports/:id/confirm` | ADMIN | Xác nhận tạo truyện và chương |
| DELETE | `/admin/epub-imports/:id` | ADMIN | Hủy phiên nhập |
| GET | `/epub-covers/:id` | Công khai | Ảnh bìa tách từ EPUB; bản nháp chỉ ADMIN xem được |

## Mã lỗi thường gặp

| HTTP | Mã | Khi nào |
| --- | --- | --- |
| 400 | `INVALID_BODY`, `INVALID_QUERY` | Dữ liệu gửi lên sai định dạng hoặc có trường lạ |
| 401 | `UNAUTHORIZED` | Thiếu hoặc hết hạn access token |
| 402 | `CHAPTER_LOCKED` | Chương VIP chưa được mở khóa hoặc chưa có quyền đọc |
| 403 | `FORBIDDEN`, `FEEDBACK_IMMUTABLE`, `USE_RATED_COMMENTS` | Không đủ vai trò hoặc gọi thao tác sửa/xóa feedback không được hỗ trợ |
| 404 | `NOT_FOUND` | Không tìm thấy tài nguyên hoặc đã bị ẩn |
| 409 | `ACCOUNT_CONFLICT`, `CHAPTER_NUMBER_CONFLICT` | Trùng email/username khi đăng ký hoặc trùng số chương trong một truyện |
| 429 | `RATE_LIMITED` | Vượt giới hạn tần suất của endpoint |
