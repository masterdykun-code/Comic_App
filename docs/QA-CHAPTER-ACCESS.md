# Kiểm thử chương và quyền đọc

Phạm vi: cấu trúc nội dung chữ/hình ảnh, mục lục, xuất bản và cấp quyền truy cập. Tham chiếu [chapters](../backend/docs/chapters.md) và [API overview](API-OVERVIEW.md). Chỉ dùng truyện/chương test.

| ID | Request/kịch bản | Kỳ vọng |
| --- | --- | --- |
| CH-01 | GET /api/stories/:storyId/chapters | Chỉ có chương đã xuất bản, đúng truyện. |
| CH-02 | GET /api/chapters/:id với chương NOVEL miễn phí | Nội dung chữ đọc được, không nhầm với trang ảnh. |
| CH-03 | GET /api/chapters/:id với chương COMIC miễn phí | Danh sách ảnh có thứ tự đúng. |
| CH-04 | GET /api/admin/stories/:storyId/chapters bằng ADMIN | Mục lục đầy đủ, cả chương nháp. |
| CH-05 | POST /api/admin/stories/:storyId/chapters với số chương trùng | 409 CHAPTER_NUMBER_CONFLICT; không tạo bản ghi thứ hai. |
| CH-06 | PUT /api/admin/chapters/:id/pages cho COMIC, sau đó đọc lại | Danh sách ảnh phản ánh thứ tự mới; không nhân đôi trang cũ. |
| CH-07 | GET /api/chapters/:id cho VIP chưa mở khóa | Không trả nội dung được bảo vệ; đối chiếu GET /api/chapters/:id/access. |
| CH-08 | PATCH /api/admin/chapters/:id/publish bằng USER | 403 FORBIDDEN; trạng thái không đổi. |

Dùng ảnh test tự tạo, không dùng trang truyện có bản quyền. Ghi status, ID chương và nội dung đã rút gọn; không đăng token. Chưa chạy kiểm thử trong PR này.
