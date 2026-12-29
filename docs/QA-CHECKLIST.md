# Checklist kiểm thử thủ công (QA)

Tài liệu dùng cho thành viên nhóm tự kiểm tra trước khi tạo pull request hoặc
trước buổi demo. Mỗi mục đánh dấu `[x]` sau khi đã chạy thử trên môi trường local.

## Chuẩn bị môi trường

- [ ] `npm ci` chạy thành công ở cả `backend`, `admin-web`, `mobile`.
- [ ] Đã sao chép `.env.example` thành `.env` và điền đủ `DATABASE_URL`, `JWT_SECRET`.
- [ ] `npx prisma migrate status` báo database đã cập nhật, không có migration treo.
- [ ] `GET /api/health` trả về trạng thái OK.

## Xác thực

- [ ] Đăng ký tài khoản mới với email hợp lệ, nhận được thông báo thành công.
- [ ] Đăng ký trùng email bị từ chối kèm thông báo rõ ràng.
- [ ] Đăng nhập đúng mật khẩu trả về token, sai mật khẩu trả về 401.
- [ ] Quên mật khẩu gửi được email đặt lại (kiểm tra cả hộp thư spam).
- [ ] Tài khoản bị khóa không đăng nhập được.

## Truyện và chương

- [ ] Danh sách truyện hiển thị đúng ảnh bìa, thể loại, trạng thái.
- [ ] Tìm kiếm theo tên truyện và theo tác giả trả về kết quả phù hợp.
- [ ] Lọc theo thể loại NOVEL / COMIC hoạt động đúng.
- [ ] Trang chi tiết truyện hiển thị mô tả, số chương và danh sách chương.
- [ ] Đọc chương: chuyển chương trước/sau, lưu tiến độ đọc.
- [ ] Chương VIP bị chặn khi tài khoản chưa mở khóa.

## Ví Coin và quyền đọc VIP

Dùng tài khoản USER và chương mẫu trên webnovel_test_db. Ghi lại số dư ban đầu.
Chạy các bước mở khóa cho cả NOVEL và COMIC theo [API Coin](../backend/docs/coins-vip.md).

- [ ] Điểm danh lần đầu trong ngày cộng 10 Coin. Thử lại cùng ngày, số dư và số giao dịch không tăng thêm.
- [ ] Trước khi mua, GET /api/chapters/:id trả 402 CHAPTER_LOCKED, không lộ nội dung chữ hoặc URL ảnh.
- [ ] Khi thiếu Coin, yêu cầu mở khóa không làm thay đổi số dư hoặc quyền đọc.
- [ ] Khi giá gửi lên khác giá hiện tại, API trả 409 VIP_PRICE_CHANGED và không trừ Coin.
- [ ] Xác nhận đúng giá khi đủ Coin. Kiểm tra số dư giảm đúng giá chương và có một giao dịch mua.
- [ ] Mở lại chương đã mua, kiểm tra không có giao dịch mới.
- [ ] Đổi sang tài khoản chưa mua trên cùng thiết bị, kiểm tra chương vẫn bị khóa.

## Tương tác người dùng

- [ ] Yêu thích và bỏ yêu thích cập nhật ngay trên giao diện.
- [ ] Bookmark lưu và mở lại đúng vị trí.
- [ ] Bình luận và đánh giá gửi thành công, hiển thị sau khi tải lại trang.
- [ ] Lịch sử đọc hiển thị các truyện vừa đọc theo thứ tự mới nhất.

## Quản trị (admin-web)

- [ ] Thêm, sửa, xóa truyện và chương với tài khoản admin.
- [ ] Tài khoản thường không truy cập được các màn hình quản trị.
- [ ] Upload ảnh bìa lên Cloudinary trả về URL hiển thị được.
- [ ] Import EPUB tạo đúng danh sách chương.

## Trước khi demo

- [ ] Không có file `.env`, khóa hay API key nào bị commit.
- [ ] `npm run build` ở `admin-web` và `backend` không lỗi.
- [ ] Đã đọc lại README và cập nhật nếu có thay đổi về cách chạy dự án.
