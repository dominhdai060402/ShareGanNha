---
title: ShareGanNha Epics and Stories
created: 2026-07-03
updated: 2026-07-03
---

# Epics và Stories: ShareGanNha

## Mục đích
Tài liệu này chuyển đổi PRD và kiến trúc thành các epics và stories cụ thể, có thể dùng làm đầu vào cho kế hoạch sprint và phát triển. Mỗi story có tiêu đề, mô tả ngắn và tiêu chí chấp nhận rõ ràng.

## Epic 1: Xác thực và hồ sơ người dùng
### EPIC-1: Authentication & Profile
Người dùng cần đăng nhập an toàn, quản lý hồ sơ và truy cập ứng dụng nhanh chóng.

#### Story 1.1: Đăng ký / đăng nhập bằng số điện thoại
- Mô tả: Người dùng nhập số điện thoại, nhận mã OTP và xác minh để đăng nhập.
- Tiêu chí chấp nhận:
  - Người dùng có thể nhập số điện thoại hợp lệ.
  - Hệ thống gửi mã OTP đến số điện thoại đã cung cấp.
  - Người dùng có thể nhập mã OTP và đăng nhập thành công.
  - Trường hợp mã OTP không hợp lệ hoặc hết hạn có thông báo lỗi rõ ràng.

#### Story 1.2: Đăng nhập bằng Google
- Mô tả: Người dùng có thể đăng nhập bằng tài khoản Google và liên kết với hồ sơ hiện có.
- Tiêu chí chấp nhận:
  - Luồng đăng nhập Google hoạt động trên Android và iOS.
  - Nếu một tài khoản Google trùng với người dùng đã tồn tại, hệ thống liên kết đúng hồ sơ.
  - Người dùng mới đăng ký qua Google có thể truy cập ứng dụng ngay lập tức.

#### Story 1.3: Chỉnh sửa hồ sơ người dùng
- Mô tả: Người dùng có thể cập nhật tên, ảnh đại diện và tùy chọn liên hệ.
- Tiêu chí chấp nhận:
  - Người dùng có thể xem và chỉnh sửa tên hiển thị.
  - Người dùng có thể tải lên ảnh đại diện hoặc dùng ảnh mặc định.
  - Thông tin hồ sơ được lưu và hiển thị nhất quán trên các màn hình bài đăng và trò chuyện.

## Epic 2: Tạo và quản lý bài đăng
### EPIC-2: Listing Management
Người tặng cần đăng bài, cập nhật trạng thái và quản lý nội dung chia sẻ.

#### Story 2.1: Tạo bài đăng món đồ
- Mô tả: Người dùng tạo bài đăng bằng cách nhập tiêu đề, mô tả, danh mục, tình trạng và địa điểm nhận đồ.
- Tiêu chí chấp nhận:
  - Người dùng có thể thêm ít nhất một ảnh và tối đa N ảnh.
  - Các trường bắt buộc được đánh dấu và không cho phép gửi nếu thiếu.
  - Bài đăng được lưu với trạng thái `available` và `location` dưới dạng một điểm địa lý.

#### Story 2.2: Chỉnh sửa và xóa bài đăng
- Mô tả: Người tặng có thể chỉnh sửa thông tin bài đăng hoặc xóa bài đăng chưa hoàn tất.
- Tiêu chí chấp nhận:
  - Người tặng có thể cập nhật tiêu đề, mô tả, danh mục, tình trạng và ảnh.
  - Người tặng có thể xóa bài đăng và bài đăng này không còn hiển thị trong khám phá.
  - Hành động xóa được xác nhận trước khi thực hiện.

#### Story 2.3: Quản lý trạng thái bài đăng
- Mô tả: Bài đăng hỗ trợ trạng thái `available`, `requested`, `reserved`, `completed`.
- Tiêu chí chấp nhận:
  - Trạng thái chuyển đổi chính xác khi có yêu cầu, chấp nhận, hoàn tất.
  - Người dùng xem trạng thái hiện tại ngay trên màn hình chi tiết bài đăng.
  - Bài đăng đã hoàn tất không còn xuất hiện trong kết quả khám phá.

## Epic 3: Khám phá theo vị trí và điều hướng
### EPIC-3: Location Discovery
Người dùng cần tìm được đồ gần họ bằng bản đồ và danh sách lọc.

#### Story 3.1: Khám phá gần đó theo vị trí hiện tại
- Mô tả: Ứng dụng hiển thị các bài đăng trong bán kính 2–5 km quanh vị trí của người dùng.
- Tiêu chí chấp nhận:
  - Ứng dụng yêu cầu quyền truy cập vị trí và xử lý khi người dùng từ chối.
  - Danh sách kết quả trả về các bài đăng `available` trong bán kính cấu hình.
  - Các bài đăng hiển thị theo khoảng cách gần nhất.

#### Story 3.2: Chế độ bản đồ và danh sách
- Mô tả: Người dùng có thể chuyển đổi giữa chế độ bản đồ và danh sách hiển thị bài đăng.
- Tiêu chí chấp nhận:
  - Bản đồ hiển thị các đánh dấu cho mỗi bài đăng gần đó.
  - Chế độ danh sách hiển thị tiêu đề, khoảng cách và trạng thái.
  - Người dùng có thể nhấn vào mục để xem chi tiết bài đăng.

#### Story 3.3: Lọc theo danh mục và khoảng cách
- Mô tả: Người dùng lọc các bài đăng theo danh mục, trạng thái và bán kính.
- Tiêu chí chấp nhận:
  - Bộ lọc danh mục hoạt động đồng thời với bộ lọc khoảng cách.
  - Kết quả cập nhật ngay khi thay đổi bộ lọc.
  - Nếu không có bài đăng phù hợp, ứng dụng hiển thị thông báo trống rõ ràng.

## Epic 4: Quy trình yêu cầu và phối hợp nhận đồ
### EPIC-4: Request Workflow
Người nhận và người tặng cần giao tiếp qua luồng yêu cầu để hoàn tất giao dịch.

#### Story 4.1: Gửi yêu cầu nhận đồ
- Mô tả: Người nhận gửi yêu cầu cho bài đăng kèm một tin nhắn ngắn.
- Tiêu chí chấp nhận:
  - Người dùng có thể gửi yêu cầu với nội dung tin nhắn tuỳ chọn.
  - Yêu cầu tạo đúng với trạng thái `pending`.
  - Người tặng nhận được thông báo về yêu cầu mới.

#### Story 4.2: Xem và phản hồi yêu cầu
- Mô tả: Người tặng xem danh sách yêu cầu cho bài đăng và chấp nhận/từ chối.
- Tiêu chí chấp nhận:
  - Người tặng xem được các yêu cầu `pending` cho bài đăng của mình.
  - Người tặng có thể chấp nhận hoặc từ chối yêu cầu.
  - Khi chấp nhận, yêu cầu chuyển sang trạng thái `accepted` và hội thoại được tạo.
  - Khi từ chối, người gửi nhận được phản hồi phù hợp.

#### Story 4.3: Hoàn tất việc nhận đồ
- Mô tả: Sau khi giao nhận, một bên đánh dấu giao dịch là hoàn tất.
- Tiêu chí chấp nhận:
  - Người dùng có thể đánh dấu `completed` cho yêu cầu/thông tin giao dịch.
  - Bài đăng đổi trạng thái sang `completed` và không còn hiển thị trong khám phá.
  - Lịch sử yêu cầu được lưu để tham chiếu.

## Epic 5: Trò chuyện nội bộ và phối hợp nhận đồ
### EPIC-5: In-App Chat
Người tặng và người nhận cần trao đổi trong ứng dụng để sắp xếp nhận đồ.

#### Story 5.1: Chat liên kết với yêu cầu
- Mô tả: Tự động tạo hội thoại khi yêu cầu được chấp nhận.
- Tiêu chí chấp nhận:
  - Mỗi yêu cầu được chấp nhận ánh xạ tới một `conversation`.
  - Người tặng và người nhận có thể truy cập hội thoại liên quan.
  - Hội thoại chứa thông tin định danh của yêu cầu và bài đăng.

#### Story 5.2: Gửi và nhận tin nhắn thời gian thực
- Mô tả: Người dùng gửi tin nhắn văn bản và nhận tin nhắn mới ngay lập tức.
- Tiêu chí chấp nhận:
  - Tin nhắn mới xuất hiện trong luồng hội thoại gần như ngay lập tức.
  - Ứng dụng sử dụng Supabase Realtime để nhận tin nhắn mới.
  - Các tin nhắn được lưu với `sender_id`, `conversation_id`, `content` và `created_at`.

#### Story 5.3: Thông báo tin nhắn và cập nhật yêu cầu
- Mô tả: Khi có tin nhắn mới hoặc cập nhật trạng thái yêu cầu, người dùng được thông báo.
- Tiêu chí chấp nhận:
  - Người dùng nhận được cảnh báo trong ứng dụng cho tin nhắn mới.
  - Cập nhật trạng thái yêu cầu (`accepted`, `completed`) phản ánh rõ trong giao diện.
  - Không có người dùng trái phép nào thấy hội thoại hoặc tin nhắn.

## Epic 6: An toàn và kiểm duyệt
### EPIC-6: Safety & Moderation
Đảm bảo môi trường chia sẻ tin cậy và giảm thiểu spam/gian lận.

#### Story 6.1: Giới hạn yêu cầu và hành vi spam
- Mô tả: Chặn hành vi lặp lại gửi yêu cầu quá nhanh và nội dung spam.
- Tiêu chí chấp nhận:
  - Người dùng không thể gửi nhiều yêu cầu cùng lúc đến cùng một bài đăng.
  - Hệ thống có kiểm tra cơ bản cho nội dung spam/từ ngữ bị cấm.
  - Hành vi vi phạm tạo ra cảnh báo cho quản trị viên hoặc quy trình xử lý.

#### Story 6.2: Kiểm duyệt nội dung và báo cáo
- Mô tả: Người dùng có thể báo cáo bài đăng hoặc người dùng, và hệ thống gắn cờ nội dung có vấn đề.
- Tiêu chí chấp nhận:
  - Người dùng có thể báo cáo bài đăng hoặc tin nhắn không phù hợp.
  - Nội dung bị báo cáo được lưu và có trạng thái báo cáo.
  - Có cơ chế đơn giản để quản trị viên xem các báo cáo.

## Ghi chú cho đội
- Story này giả định sử dụng Supabase RLS cho các truy cập dữ liệu an toàn.
- Story về chat nên triển khai kênh realtime theo hội thoại để tránh đăng ký quá rộng.
- Tài liệu này phù hợp làm đầu vào cho sprint planning và dev story creation.
