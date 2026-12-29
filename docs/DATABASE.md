# Cơ sở dữ liệu

Tổng quan schema PostgreSQL của Backend. Nguồn chuẩn là
[backend/prisma/schema.prisma](../backend/prisma/schema.prisma); tài liệu này
giải thích quan hệ và các ràng buộc để đọc schema nhanh hơn.

## Sơ đồ quan hệ

GitHub hiển thị sơ đồ Mermaid ngay trong trang này.

```mermaid
erDiagram
    User ||--o{ Story : "tạo"
    User ||--o{ Favorite : "yêu thích"
    User ||--o{ ReadingProgress : "tiến độ đọc"
    User ||--o{ ReadingHistory : "lịch sử đọc"
    User ||--o{ Rating : "đánh giá"
    User ||--o{ Comment : "bình luận"
    User ||--o{ Bookmark : "đánh dấu"
    User ||--o{ ChapterUnlock : "mở khóa"
    User ||--o{ CoinDailyActivity : "nhiệm vụ ngày"
    User ||--o| CoinWallet : "ví"
    User ||--o| PasswordReset : "đặt lại mật khẩu"
    User ||--o{ AuthSession : "phiên đăng nhập"

    Story ||--o{ Chapter : "gồm"
    Story ||--o{ StoryGenre : "phân loại"
    Genre ||--o{ StoryGenre : "thuộc"
    Story ||--o{ Favorite : ""
    Story ||--o{ ReadingProgress : ""
    Story ||--o{ ReadingHistory : ""
    Story ||--o{ Rating : ""
    Story ||--o{ Comment : ""
    Story ||--o{ Bookmark : ""

    Chapter ||--o{ ChapterPage : "trang truyện"
    Chapter ||--o{ ReadingProgress : "đọc tới"
    Chapter ||--o{ ReadingHistory : ""
    Chapter ||--o{ Bookmark : ""
    Chapter ||--o{ ChapterUnlock : "mở khóa"

    Comment ||--o{ Comment : "trả lời"
    AuthSession ||--o{ RefreshToken : "cấp"
    CoinWallet ||--o{ CoinTransaction : "biến động số dư"
```

Tên bảng vật lý dùng snake_case và được khai báo bằng `@@map` trong schema;
ví dụ model `ReadingProgress` tương ứng bảng `reading_progress`.

## Bảng và vai trò

| Bảng | Vai trò |
| --- | --- |
| `users` | Tài khoản, vai trò `USER`/`ADMIN` và trạng thái `ACTIVE`/`BANNED` |
| `stories` | Truyện chữ (`NOVEL`) và truyện tranh (`COMIC`), trạng thái xuất bản |
| `genres`, `story_genres` | Thể loại và bảng nối nhiều-nhiều với truyện |
| `chapters` | Chương của truyện, đánh dấu VIP và giá Coin |
| `chapter_pages` | Danh sách ảnh của chương truyện tranh |
| `favorites` | Truyện yêu thích của người dùng |
| `reading_progress` | Vị trí đọc hiện tại, mỗi người dùng một bản ghi cho mỗi truyện |
| `reading_history` | Nhật ký các chương đã đọc |
| `bookmarks` | Vị trí đánh dấu thủ công, mỗi người dùng một bản ghi cho mỗi chương |
| `ratings` | Điểm đánh giá và nhận xét ngắn, mỗi người dùng một bản ghi cho mỗi truyện |
| `comments` | Bình luận và trả lời theo `parent_id` |
| `auth_sessions`, `refresh_tokens` | Phiên đăng nhập và refresh token đã băm |
| `password_resets` | Mã đặt lại mật khẩu đã băm, có giới hạn số lần thử |
| `coin_wallets`, `coin_transactions` | Số dư Coin và sổ cái biến động |
| `chapter_unlocks` | Chương VIP đã mở khóa bằng Coin |
| `coin_daily_activities` | Tiến độ nhiệm vụ ngày dùng để chống cộng trùng |

## Ràng buộc đáng chú ý

- Khóa chính là UUID (`@db.Uuid`) cho hầu hết bảng; bảng nối dùng khóa chính
  ghép như `story_genres(story_id, genre_id)`.
- `chapters` có `@@unique([storyId, chapterNumber])` để đánh số chương không
  trùng trong một truyện, và `@@unique([id, storyId])` để khóa ngoại ghép bảo
  đảm chương luôn thuộc đúng truyện.
- `reading_progress`, `reading_history`, `bookmarks`, `comments` cũng dùng khóa
  ngoại ghép `[chapterId, storyId]` để dữ liệu không lệch truyện.
- Phần lớn khóa ngoại dùng `onDelete: Restrict` nhằm giữ toàn vẹn dữ liệu; riêng
  `chapter_unlocks` xóa theo `Chapter` để không giữ lại quyền mở khóa của chương
  đã bị xóa, trong khi sổ cái `coin_transactions` vẫn giữ nguyên.
- `coin_transactions.event_key` là duy nhất, dùng để chống ghi trùng một giao
  dịch khi yêu cầu được gửi lặp.
- `progress_percent` là `Decimal(5,2)` để lưu chính xác `100.00`; biên 0–100 được
  kiểm tra thêm ở tầng ứng dụng và migration.
- Thời gian dùng `Timestamptz(3)` để giữ múi giờ và độ chính xác mili giây.

## Enum

| Enum | Giá trị |
| --- | --- |
| `UserRole` | `USER`, `ADMIN` |
| `UserStatus` | `ACTIVE`, `BANNED` |
| `StoryType` | `NOVEL`, `COMIC` |
| `StoryStatus` | `ONGOING`, `COMPLETED` |
| `PublishStatus` | `DRAFT`, `PUBLISHED` |
| `CommentStatus` | `VISIBLE`, `HIDDEN` |

## Chỉ mục

Schema đặt chỉ mục theo các truy vấn thực tế, ví dụ:

- `stories(publish_status, created_at DESC)` và
  `stories(type, publish_status, status, updated_at DESC)` cho danh sách và lọc.
- `chapters(story_id, publish_status, chapter_number)` cho mục lục chương.
- `reading_history(user_id, story_id, read_at DESC)` cho lịch sử đọc gần đây.
- `comments(story_id, status, created_at DESC)` cho danh sách bình luận.
- `comments(parent_id, story_id, status, created_at, id)` cho danh sách và đếm
  trả lời của một bình luận gốc.
- `coin_transactions(user_id, created_at DESC, id DESC)` cho sổ cái Coin.

Khi thêm truy vấn mới có điều kiện lọc hoặc sắp xếp thường dùng, cân nhắc bổ
sung chỉ mục tương ứng trong schema và tạo migration đi kèm.
