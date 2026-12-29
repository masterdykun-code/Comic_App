# Kiểm thử truyện và thể loại

Phạm vi: danh sách công khai, truy vấn tìm kiếm/phân trang, quản trị vòng đời xuất bản. Tham chiếu [stories](../backend/docs/stories.md), [story lifecycle](../backend/docs/story-lifecycle.md) và [API overview](API-OVERVIEW.md).

Chuẩn bị một thể loại test, một truyện NOVEL nháp và một truyện COMIC đã xuất bản; dùng ID thực tế và tham số query đúng tài liệu module.

| ID | Request/kịch bản | Kỳ vọng |
| --- | --- | --- |
| ST-01 | GET /api/genres, GET /api/genres/:id | Thể loại hợp lệ xuất hiện và chi tiết khớp ID. |
| ST-02 | GET /api/stories lúc có truyện nháp và đã xuất bản | Chỉ truyện đã xuất bản xuất hiện công khai. |
| ST-03 | Tìm kiếm/lọc GET /api/stories theo query hợp lệ | Kết quả đúng tiêu chí, phân trang không trùng ID. |
| ST-04 | GET /api/genres/:id/stories | Kết quả thuộc thể loại đã chọn; kiểm tra trang kế tiếp. |
| ST-05 | PATCH /api/stories/:id/publish bằng ADMIN | Truyện nháp đủ điều kiện xuất hiện công khai. |
| ST-06 | PATCH /api/admin/stories/:id/unpublish bằng ADMIN | Truyện bị ẩn khỏi danh sách công khai; admin vẫn tra cứu được. |
| ST-07 | POST /api/stories bằng USER | 403 FORBIDDEN; không tạo truyện. |
| ST-08 | GET /api/stories/:id với ID không tồn tại | 404 NOT_FOUND. |

Lưu ID fixture, query đã dùng, status và kết quả. Không dùng dữ liệu truyện thật làm fixture. Đây là checklist đề xuất, chưa báo cáo PASS/FAIL.
