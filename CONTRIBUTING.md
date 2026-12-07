# Hướng dẫn đóng góp

Tài liệu này mô tả cách làm việc với repository để lịch sử Git dễ đọc và mọi
thay đổi đều kiểm tra được. Áp dụng cho cả ba phần `backend`, `admin-web` và
`mobile`.

## Nhánh

- `main` là nhánh ổn định, chỉ nhận thay đổi đã kiểm tra.
- Mỗi việc làm trên một nhánh riêng, đặt tên theo dạng:
  - `feat/ten-ngan-gon` cho chức năng mới
  - `fix/ten-loi` cho sửa lỗi
  - `docs/ten-tai-lieu` cho tài liệu
  - `chore/viec-nho` cho cấu hình, dependency, dọn dẹp
- Tên nhánh dùng chữ thường, không dấu, phân tách bằng dấu gạch ngang.

## Commit

Thông điệp commit theo dạng `loại: nội dung ngắn`, phần nội dung viết ở thể
mệnh lệnh và nêu việc đã làm, không nêu tên file.

Các loại đang dùng:

| Loại | Dùng khi |
| --- | --- |
| `feat` | Thêm chức năng hoặc thay đổi hành vi người dùng thấy được |
| `fix` | Sửa lỗi |
| `docs` | Chỉ thay đổi tài liệu |
| `refactor` | Đổi cấu trúc mã, không đổi hành vi |
| `test` | Thêm hoặc sửa kiểm thử |
| `chore` | Cấu hình, dependency, công cụ, không ảnh hưởng mã chạy |
| `ci` | Thay đổi cấu hình tích hợp liên tục |

Quy ước thêm:

- Một commit nên giải quyết một việc; tránh gộp nhiều thay đổi không liên quan.
- Không commit file sinh ra khi chạy (`dist`, `node_modules`, log, ảnh upload).
- Không commit `.env` thật, mật khẩu, JWT, API key hoặc nội dung truyện/EPUB
  không có quyền phân phối.
- Nếu commit chạm vào migration, ghi rõ trong phần thân commit là đã kiểm tra
  `npx prisma migrate status` trên database đích.
- Sửa commit vừa tạo bằng `git commit --amend`; không sửa commit đã đẩy lên
  nhánh dùng chung trừ khi cả nhóm thống nhất.

## Trước khi commit

Chạy kiểm tra tương ứng với phần đã sửa, theo mục "Kiểm tra" trong
[README.md](README.md):

- `backend`: `npm run typecheck`, `npm run build`
- `admin-web`: `npm run typecheck`, `npm run lint`, `npm test`, `npm run build`
- `mobile`: `npm run typecheck`, `npm run lint`, `npm test`

Kiểm thử ghi dữ liệu phải chạy trên `webnovel_test_db` với `backend/.env.integration`,
không dùng database chính.

## Pull request

1. Đẩy nhánh lên và mở pull request vào `main`.
2. Mô tả ngắn: việc đã làm, cách kiểm tra, phần còn ảnh hưởng (nếu có).
3. Đính kèm ảnh chụp màn hình với thay đổi giao diện ở `admin-web` hoặc `mobile`.
4. Chỉ merge khi đã chạy xong các lệnh kiểm tra ở trên.
5. Xóa nhánh sau khi merge.

## Tài liệu

- Chỉ mục tài liệu: [docs/README.md](docs/README.md).
- Tài liệu chi tiết của API nằm trong [backend/docs](backend/docs).
- Checklist kiểm thử thủ công: [docs/QA-CHECKLIST.md](docs/QA-CHECKLIST.md).

Khi thêm chức năng mới, cập nhật tài liệu cùng lúc với mã nguồn để tài liệu
không bị lệch so với hành vi thực tế.
