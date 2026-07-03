---
title: ShareGanNha
created: 2026-07-02
updated: 2026-07-02
---

# PRD: ShareGanNha
*Tiêu đề làm việc — xác nhận.*

## 0. Mục đích tài liệu
PRD này xác định hướng đi sản phẩm ban đầu cho ShareGanNha, một ứng dụng di động dựa trên Flutter giúp hàng xóm và cộng đồng địa phương chia sẻ các vật dụng còn sử dụng được, gửi yêu cầu lấy các món đồ họ cần, và phối hợp nhận đồ thông qua khám phá dựa trên vị trí và trò chuyện thời gian thực. Tài liệu này được thiết kế cho các bên liên quan về sản phẩm, nhà thiết kế và kỹ sư như một tài liệu tham chiếu dùng chung về phạm vi, ưu tiên và xác thực. Tài liệu này sử dụng cấu trúc dựa trên bảng thuật ngữ và bao gồm các giả định và câu hỏi mở một cách rõ ràng để đội ngũ có thể tinh chỉnh sản phẩm trước khi triển khai.

## 1. Tầm nhìn
ShareGanNha tồn tại để giảm lãng phí, tăng cường kết nối cộng đồng địa phương và giúp mọi người dễ dàng tặng đi những món đồ họ không còn cần đến trong khi hỗ trợ người khác tiếp cận những thứ họ cần ở gần họ. Sản phẩm cần có cảm giác đơn giản, đáng tin cậy và phù hợp với bối cảnh địa phương, cho phép người dùng khám phá các món đồ có sẵn xung quanh mình trong một bán kính phù hợp và sắp xếp việc nhận đồ nhanh chóng mà không cần một nền tảng marketplace riêng biệt.

Trong phiên bản đầu tiên, ứng dụng nên tập trung vào niềm tin, an toàn và tốc độ. Người dùng nên có thể tạo bài đăng, tìm các cơ hội ở gần, gửi yêu cầu nhận đồ và phối hợp việc nhận đồ trong một trải nghiệm di động liền mạch. Giá trị dài hạn của sản phẩm nằm ở việc trở thành một mạng lưới chia sẻ địa phương đáng tin cậy thay vì một marketplace bán lại chung chung.

## 2. Người dùng mục tiêu

### 2.1 Công việc cần giải quyết
- Tặng đi những món đồ hữu ích vẫn còn tốt nhưng không còn cần thiết.
- Tìm các món đồ gần đó miễn phí hoặc có thể nhận tại chỗ.
- Giảm lãng phí bằng cách phân phối lại hàng hóa trong cộng đồng địa phương.
- Sắp xếp việc nhận đồ nhanh chóng và an toàn mà không cần dùng công cụ nhắn tin bên ngoài.
- Xây dựng niềm tin thông qua xác minh danh tính, thông tin chi tiết rõ ràng về món đồ và trao đổi trực tiếp.

### 2.2 Người không dùng trong v1
- Những người muốn các tính năng thương mại điện tử đầy đủ như vận chuyển, thanh toán hoặc bảng điều khiển người bán.
- Những người muốn một marketplace rộng lớn với kho hàng quy mô lớn và bộ lọc tìm kiếm nâng cao.
- Những người cần quy trình kiểm duyệt và tuân thủ ở cấp doanh nghiệp trong v1.

### 2.3 Những hành trình người dùng chính
- **UJ-1. Một người dùng chia sẻ một món đồ họ không còn cần.**
  - **Nhân vật + bối cảnh:** Một cư dân muốn tặng đi một chiếc sofa, xe đẩy cho bé hoặc một thiết bị trong bếp.
  - **Trạng thái bắt đầu:** Người dùng đã xác thực và đang ở màn hình chính.
  - **Hành trình:** Người dùng nhấn Tạo bài đăng, thêm ảnh, viết tiêu đề và mô tả, chọn danh mục, thiết lập địa điểm nhận đồ và đăng món đồ.
  - **Đỉnh điểm:** Bài đăng xuất hiện trong kết quả khám phá gần đó và trở nên hiển thị với các người dùng khác trong phạm vi.
  - **Kết thúc:** Người dùng có thể nhận yêu cầu và bắt đầu trò chuyện với những người quan tâm.

- **UJ-2. Một người dùng khám phá một món đồ gần đó mà họ muốn.**
  - **Nhân vật + bối cảnh:** Một người dùng cần một món đồ cụ thể nhanh chóng và muốn tìm các lựa chọn ở gần.
  - **Trạng thái bắt đầu:** Người dùng đã xác thực và đã cấp quyền truy cập vị trí.
  - **Hành trình:** Người dùng mở bản đồ hoặc nguồn khám phá, lọc theo danh mục và khoảng cách, và xem lại các bài đăng gần họ.
  - **Đỉnh điểm:** Người dùng tìm thấy một món đồ phù hợp và nhấn để gửi yêu cầu nhận.
  - **Kết thúc:** Yêu cầu được gửi cho người tặng, và cả hai người có thể phối hợp nhận đồ trong trò chuyện.

- **UJ-3. Người tặng và người nhận sắp xếp việc nhận đồ một cách an toàn.**
  - **Nhân vật + bối cảnh:** Người tặng và người nhận quan tâm cần phối hợp một buổi giao nhận nhanh.
  - **Trạng thái bắt đầu:** Một yêu cầu đã được chấp nhận hoặc đang chờ xử lý.
  - **Hành trình:** Cả hai người mở cuộc trò chuyện, trao đổi chi tiết, xác nhận thời gian và địa điểm nhận đồ, và hoàn tất việc giao nhận.
  - **Đỉnh điểm:** Món đồ được lấy thành công và giao dịch được đánh dấu là hoàn tất.
  - **Kết thúc:** Người dùng có thể để lại đánh giá hoặc lưu trữ tương tác.

## 3. Thuật ngữ
- **Người dùng** — Một người có thể tạo bài đăng, gửi yêu cầu nhận đồ, trò chuyện và quản lý tài khoản của mình.
- **Người tặng** — Một Người dùng cung cấp một món đồ để chia sẻ.
- **Người nhận** — Một Người dùng gửi yêu cầu nhận một món đồ từ người tặng.
- **Bài đăng** — Một bài đăng được tạo bởi người tặng mô tả một món đồ có sẵn để chia sẻ.
- **Danh mục** — Một phân loại cấp cao dùng để tổ chức bài đăng như Nội thất, Điện tử, Em bé, Gia dụng hoặc Quần áo.
- **Địa điểm nhận đồ** — Một địa điểm liên quan đến bài đăng, thường là điểm giao nhận thực tế gần nhất của người tặng.
- **Bán kính** — Khoảng cách tìm kiếm áp dụng cho các bài đăng gần đó, ban đầu được đặt ở mức 2–5 km quanh vị trí hiện tại của Người dùng.
- **Yêu cầu** — Một yêu cầu chính thức được Người nhận gửi tới Người tặng cho một bài đăng cụ thể.
- **Cuộc trò chuyện** — Một luồng nhắn tin nội bộ giữa người tặng và người nhận để phối hợp nhận đồ.
- **Kiểm duyệt** — Các hành động xem xét và thực thi được dùng để ngăn chặn lạm dụng, gian lận hoặc hành vi không an toàn.

## 4. Tính năng

### 4.1 Xác thực và quản lý tài khoản
**Mô tả:** Người dùng nên có thể tạo tài khoản và truy cập ứng dụng một cách an toàn bằng phương thức xác thực qua số điện thoại và đăng nhập bằng Google. Trải nghiệm cần nhanh, ít bước và đáng tin cậy, đặc biệt với người dùng lần đầu. Tính năng này hiện thực hóa UJ-1 và UJ-2.

**Yêu cầu chức năng:**

#### FR-1: Đăng ký và đăng nhập bằng số điện thoại
Người dùng có thể đăng ký hoặc đăng nhập bằng số điện thoại với xác minh OTP. Hiện thực hóa UJ-1, UJ-2.

**Hệ quả (có thể kiểm thử):**
- Ứng dụng gửi một mã một lần tới số điện thoại đã cung cấp và chỉ cho phép truy cập sau khi xác minh thành công.
- Người dùng có thể thử xác minh lại trong một khoảng thời gian xác định và nhận thông báo lỗi cho mã không hợp lệ hoặc hết hạn.

#### FR-2: Đăng nhập bằng Google
Người dùng có thể đăng nhập bằng Google và liên kết tài khoản với hồ sơ trong ứng dụng. Hiện thực hóa UJ-1, UJ-2.

**Hệ quả (có thể kiểm thử):**
- Xác thực bằng Google tạo hoặc liên kết hồ sơ người dùng mà không cần thiết lập tài khoản thủ công.
- Người dùng có thể truy cập ứng dụng sau khi xác thực bằng Google mà không tạo tài khoản trùng lặp.

#### FR-3: Thiết lập hồ sơ và quản lý tài khoản
Người dùng có thể hoàn thành hồ sơ với tên, ảnh đại diện và tùy chọn liên hệ. Hiện thực hóa UJ-1, UJ-3.

**Hệ quả (có thể kiểm thử):**
- Người dùng có thể chỉnh sửa hồ sơ sau khi tạo tài khoản.
- Ứng dụng lưu trữ dữ liệu hồ sơ một cách an toàn và hiển thị hồ sơ nhất quán trên các bài đăng và cửa sổ trò chuyện.

**Yêu cầu phi chức năng riêng cho tính năng:**
- Các quy trình xác thực phải bảo vệ quyền riêng tư của người dùng và ngăn chặn truy cập trái phép.
- Khôi phục tài khoản và xử lý phiên đăng nhập phải đủ linh hoạt trước trường hợp mã token hết hạn và thiết bị thay đổi.

### 4.2 Đăng bài và quản lý bài đăng
**Mô tả:** Người tặng nên có thể đăng các cơ hội chia sẻ với thông tin chi tiết phong phú về món đồ để người nhận có thể đánh giá nhanh. Quy trình đăng bài cần giảm tối thiểu bước làm thủ công trong khi vẫn thu thập đủ thông tin để xây dựng niềm tin. Tính năng này hiện thực hóa UJ-1.

**Yêu cầu chức năng:**

#### FR-4: Tạo bài đăng
Một Người tặng có thể tạo bài đăng bằng cách tải lên một hoặc nhiều hình ảnh, nhập tiêu đề, mô tả, danh mục, tình trạng món đồ và địa điểm nhận đồ. Hiện thực hóa UJ-1.

**Hệ quả (có thể kiểm thử):**
- Một bản nháp hoặc bài đăng đã đăng chỉ được tạo sau khi các trường bắt buộc được xác thực.
- Ứng dụng lưu trữ hình ảnh đã tải lên và hiển thị chúng trong màn hình chi tiết bài đăng.

#### FR-5: Chỉnh sửa và xóa bài đăng
Một Người tặng có thể chỉnh sửa hoặc xóa bài đăng đang hoạt động trước khi nó được nhận hoặc hoàn tất. Hiện thực hóa UJ-1.

**Hệ quả (có thể kiểm thử):**
- Một Người tặng có thể cập nhật thông tin bài đăng và nội dung hình ảnh sau khi tạo.
- Xóa một bài đăng sẽ loại bỏ nó khỏi kết quả khám phá và quy trình yêu cầu.

#### FR-6: Quản lý trạng thái bài đăng
Hệ thống phải hỗ trợ các trạng thái bài đăng như Có sẵn, Đã được yêu cầu, Đã giữ chỗ và Đã hoàn tất. Hiện thực hóa UJ-1, UJ-3.

**Hệ quả (có thể kiểm thử):**
- Một bài đăng có thể chuyển đổi giữa các trạng thái dựa trên hành động của người dùng và các sự kiện theo thời gian.
- Người dùng có thể thấy rõ món đồ vẫn còn sẵn hay không.

**Yêu cầu phi chức năng riêng cho tính năng:**
- Tải lên phương tiện nên xử lý các kích cỡ hình ảnh phổ biến một cách hiệu quả và duy trì hiệu suất chấp nhận được trên mạng di động.

### 4.3 Khám phá gần đó và xem bản đồ
**Mô tả:** Người dùng nên có thể khám phá các món đồ có sẵn quanh mình bằng trải nghiệm bản đồ hoặc danh sách. Trải nghiệm khám phá mặc định nên dùng vị trí hiện tại của người dùng và cung cấp một bán kính thực tế từ 2–5 km, kèm các điều khiển rõ ràng để chỉnh phạm vi tìm kiếm. Tính năng này hiện thực hóa UJ-2.

**Yêu cầu chức năng:**

#### FR-7: Khám phá bài đăng theo vị trí
Ứng dụng có thể hiển thị các bài đăng trong một bán kính có thể cấu hình quanh vị trí hiện tại của người dùng. Hiện thực hóa UJ-2.

**Hệ quả (có thể kiểm thử):**
- Ứng dụng hiển thị các bài đăng gần đó khi đã được cấp quyền vị trí và người dùng đã bật tính năng khám phá theo vị trí.
- Ứng dụng hiển thị thông báo trạng thái trống khi không có bài đăng nào trong bán kính đã chọn.

#### FR-8: Chế độ bản đồ và danh sách
Người dùng có thể chuyển đổi giữa chế độ bản đồ và chế độ danh sách cho các bài đăng gần đó. Hiện thực hóa UJ-2.

**Hệ quả (có thể kiểm thử):**
- Bản đồ hiển thị các đánh dấu bài đăng có thể nhấn để xem chi tiết món đồ.
- Chế độ danh sách hiển thị cùng các bài đăng đó với các tùy chọn sắp xếp và lọc.

#### FR-9: Tìm kiếm và lọc
Người dùng có thể lọc các bài đăng gần đó theo danh mục, trạng thái có sẵn và khoảng cách. Hiện thực hóa UJ-2.

**Hệ quả (có thể kiểm thử):**
- Trải nghiệm tìm kiếm chỉ trả về các bài đăng khớp với các bộ lọc đã chọn.
- Các bộ lọc phản ánh nhất quán ở cả chế độ bản đồ và chế độ danh sách.

**Yêu cầu phi chức năng riêng cho tính năng:**
- Các tính năng dựa trên vị trí phải tôn trọng quyền riêng tư, yêu cầu cấp quyền một cách rõ ràng và cho phép người dùng tắt chia sẻ vị trí.
- Kết quả khám phá nên tải nhanh và giảm dần một cách mượt mà trên kết nối chậm hơn.

### 4.4 Yêu cầu và thực hiện món đồ
**Mô tả:** Người nhận nên có thể gửi yêu cầu lấy các món đồ họ muốn, trong khi người tặng nên có thể xem xét và phản hồi các yêu cầu. Quy trình này nên giúp chuyển từ quan tâm sang phối hợp một cách dễ dàng mà không gây rắc rối không cần thiết. Tính năng này hiện thực hóa UJ-2 và UJ-3.

**Yêu cầu chức năng:**

#### FR-10: Gửi yêu cầu
Một Người nhận có thể gửi yêu cầu cho một bài đăng và kèm theo một tin nhắn ngắn tới Người tặng. Hiện thực hóa UJ-2.

**Hệ quả (có thể kiểm thử):**
- Một yêu cầu tạo ra một tương tác đang chờ xử lý gắn với bài đăng.
- Người tặng nhận được thông báo và có thể xem yêu cầu trong bảng điều khiển của mình.

#### FR-11: Chấp nhận, từ chối hoặc hủy yêu cầu
Một Người tặng có thể chấp nhận, từ chối hoặc hủy một yêu cầu, và một Người nhận có thể hủy yêu cầu của riêng mình. Hiện thực hóa UJ-2, UJ-3.

**Hệ quả (có thể kiểm thử):**
- Các thay đổi trạng thái được phản ánh ngay lập tức ở cả hai phía người dùng.
- Hệ thống ngăn chặn các yêu cầu mâu thuẫn cho các món đồ không còn sẵn nữa.

#### FR-12: Xác nhận nhận đồ
Ứng dụng nên hỗ trợ quy trình hoàn tất đơn giản để đánh dấu việc giao nhận đã hoàn tất sau khi lấy đồ. Hiện thực hóa UJ-3.

**Hệ quả (có thể kiểm thử):**
- Người dùng có thể đánh dấu một giao dịch là hoàn tất khi việc nhận đồ đã diễn ra.
- Các giao dịch đã hoàn tất được chuyển khỏi hàng đợi yêu cầu đang hoạt động.

**Ghi chú:**
- [NOTE FOR PM] Đội ngũ sản phẩm cần quyết định xem xác nhận nhận đồ nên là thủ công, tự động hay được hỗ trợ bằng một bước xác nhận nhẹ như nút xác nhận.

### 4.5 Trò chuyện thời gian thực nội bộ
**Mô tả:** Khi một yêu cầu được chấp nhận, người tặng và người nhận nên có thể trao đổi trong ứng dụng để phối hợp chi tiết nhận đồ. Trải nghiệm trò chuyện nên nhẹ, đáng tin cậy và tập trung vào việc phối hợp giao dịch hơn là nhắn tin xã hội chung. Tính năng này hiện thực hóa UJ-3.

**Yêu cầu chức năng:**

#### FR-13: Tạo và gửi tin nhắn trò chuyện
Người dùng có thể mở một cuộc trò chuyện gắn với một yêu cầu và gửi tin nhắn văn bản theo thời gian thực. Hiện thực hóa UJ-3.

**Hệ quả (có thể kiểm thử):**
- Tin nhắn xuất hiện trong luồng cuộc trò chuyện ngay khi được gửi.
- Ứng dụng lưu giữ lịch sử tin nhắn cho giao dịch đang hoạt động.

#### FR-14: Thông báo tin nhắn
Người dùng nhận thông báo trong ứng dụng và qua push cho tin nhắn mới hoặc cập nhật yêu cầu khi có liên quan. Hiện thực hóa UJ-3.

**Hệ quả (có thể kiểm thử):**
- Một người dùng nhận được thông báo khi có tin nhắn mới trong một cuộc trò chuyện đang hoạt động.
- Tùy chọn thông báo có thể được cấu hình bởi người dùng.

**Yêu cầu phi chức năng riêng cho tính năng:**
- Trò chuyện nên phản hồi nhanh và đáng tin cậy ngay cả trên kết nối di động yếu.
- Việc gửi và đồng bộ tin nhắn nên nhất quán giữa các phiên làm việc của ứng dụng.

### 4.6 An toàn, niềm tin và kiểm duyệt
**Mô tả:** Vì ứng dụng này liên quan đến việc gặp gỡ địa phương và các món đồ được chia sẻ, an toàn và niềm tin là yếu tố cốt lõi của việc thu hút người dùng. Nền tảng nên bao gồm các điều khiển cơ bản về báo cáo, kiểm duyệt và ngăn chặn lạm dụng ngay từ đầu. Tính năng này hỗ trợ trải nghiệm sản phẩm rộng hơn và bảo vệ cộng đồng.

**Yêu cầu chức năng:**

#### FR-15: Báo cáo và chặn người dùng
Người dùng có thể báo cáo hành vi đáng ngờ, nội dung không phù hợp hoặc tương tác không an toàn và chặn các tài khoản khác nếu cần. Hiện thực hóa UJ-3.

**Hệ quả (có thể kiểm thử):**
- Báo cáo tạo ra một bản ghi có thể xem xét cho các quy trình kiểm duyệt.
- Hành vi lạm dụng lặp lại hoặc nghiêm trọng có thể kích hoạt hạn chế tài khoản.

#### FR-16: Điều khiển an toàn cho nội dung và người dùng
Hệ thống hỗ trợ các quy tắc kiểm duyệt cơ bản như nội dung bài đăng bị cấm, ngăn spam và phát hiện tài khoản giả mạo. Hiện thực hóa UJ-3.

**Hệ quả (có thể kiểm thử):**
- Ứng dụng ngăn các bài đăng rõ ràng không hợp lệ hoặc không an toàn khỏi được đăng.
- Các hành động kiểm duyệt có thể kiểm toán và hiển thị cho đội hỗ trợ.

**Yêu cầu phi chức năng riêng cho tính năng:**
- Ứng dụng nên cung cấp các biện pháp bảo vệ quyền riêng tư rõ ràng cho dữ liệu người dùng và các tương tác dựa trên vị trí.

## 5. Mục tiêu không bao gồm (rõ ràng)
- Sản phẩm v1 này không phải là một marketplace đầy đủ với thanh toán, vận chuyển hoặc theo dõi đơn hàng.
- Sản phẩm v1 này không phải là một mạng xã hội chung với bảng tin công khai, công cụ người có ảnh hưởng hoặc khám phá nội dung ngoài việc chia sẻ đồ vật.
- Sản phẩm v1 này không nhằm hỗ trợ các doanh nghiệp bán lại thương mại hoặc quản lý kho hàng của nhiều người bán.
- Sản phẩm v1 này không bao gồm việc ghép nối thông minh bằng AI, kiểm duyệt tự động nâng cao hoặc đề xuất dự đoán.

## 6. Phạm vi MVP

### 6.1 Trong phạm vi
- Xác thực bằng số điện thoại và Google
- Tạo, chỉnh sửa và xóa bài đăng
- Khám phá gần đó bằng chế độ bản đồ và danh sách
- Quy trình gửi và phản hồi yêu cầu
- Trò chuyện thời gian thực nội bộ để phối hợp nhận đồ
- Báo cáo an toàn và chặn cơ bản

### 6.2 Ngoài phạm vi của MVP
- Thanh toán hoặc ký quỹ trong ứng dụng
- Vận chuyển hoặc logistics giao hàng
- Phân tích marketplace nâng cao cho người tặng
- Nhóm cộng đồng công khai hoặc không gian tổ chức nhiều người dùng
- Bảng điều khiển quản trị đầy đủ với công cụ kiểm duyệt sâu
- Đề xuất hoặc ghép nối thông minh được tạo bởi AI

## 7. Chỉ số thành công

**Cấp chính**
- **SM-1:** Tỷ lệ chuyển đổi từ bài đăng sang yêu cầu — mục tiêu ít nhất 10% số bài đăng đã đăng nhận được ít nhất một yêu cầu trong vòng 7 ngày. Xác thực FR-4, FR-10.
- **SM-2:** Tỷ lệ hoàn tất nhận đồ thành công — mục tiêu ít nhất 70% các yêu cầu được chấp nhận dẫn đến xác nhận nhận đồ hoàn tất. Xác thực FR-11, FR-12.
- **SM-3:** Người dùng hoạt động hàng tuần — mục tiêu 1.000 người dùng hoạt động trong khu vực ra mắt ban đầu trong vòng 90 ngày. Xác thực FR-1, FR-2, FR-7.

**Cấp phụ**
- **SM-4:** Tỷ lệ sử dụng lặp lại — mục tiêu ít nhất 30% người dùng tạo hoặc yêu cầu ít nhất một món đồ một lần nữa trong vòng 30 ngày. Xác thực FR-4, FR-10.
- **SM-5:** Mức độ tham gia trò chuyện — mục tiêu ít nhất 80% các yêu cầu được chấp nhận có ít nhất một tin nhắn trò chuyện. Xác thực FR-13, FR-14.

**Chỉ số phản biện**
- **SM-C1:** Số báo cáo lạm dụng trên 1.000 người dùng hoạt động — không nên tăng mạnh khi mức sử dụng tăng. Đối trọng với SM-3.
- **SM-C2:** Thời gian để đạt được giao dịch thành công đầu tiên — không nên trở nên quá dài, nếu không ứng dụng sẽ cảm thấy kém hiệu quả. Đối trọng với tối ưu hóa theo số lượng bài đăng.

## 8. Câu hỏi mở
1. Liệu sản phẩm có nên chỉ giới hạn ở việc chia sẻ miễn phí hay cũng nên hỗ trợ các trao đổi có giá thấp hoặc “chỉ nhận tại chỗ”?
2. Khu vực ra mắt mục tiêu là gì: một thành phố, một khu vực hay một triển khai ở cấp quốc gia rộng hơn?
3. Người dùng có được phép thấy vị trí chính xác của nhau hay ứng dụng nên dùng các vùng nhận đồ gần đúng để bảo vệ quyền riêng tư?
4. Mức độ xác minh danh tính cần thiết để xây dựng niềm tin trong v1 là gì: chỉ xác minh bằng số điện thoại hay thêm các kiểm tra khác như xác minh hồ sơ?
5. Trò chuyện có nên chỉ khả dụng sau khi một yêu cầu được chấp nhận hay cũng nên hỗ trợ hỏi trước khi gửi yêu cầu?
6. Chính sách kiểm duyệt nào là phù hợp cho việc gặp gỡ địa phương an toàn, đặc biệt liên quan đến trẻ vị thành niên và các vật dụng có giá trị cao?
7. Ứng dụng có nên hỗ trợ thông báo cho các bài đăng mới gần đó, hay chỉ cho các yêu cầu và cuộc trò chuyện đang hoạt động?
8. Những danh mục nào nên được ưu tiên trong v1: Nội thất, Điện tử, Em bé, Gia dụng, Quần áo hay một bộ khởi động nhỏ hơn?

## 9. Chỉ mục giả định
- [ASSUMPTION] Phiên bản ban đầu sẽ tập trung vào việc chia sẻ địa phương thay vì hành vi marketplace ở quy mô quốc gia.
- [ASSUMPTION] Người dùng sẽ cấp quyền vị trí cho trải nghiệm khám phá để mang lại giá trị.
- [ASSUMPTION] Ứng dụng sẽ dựa vào OTP qua điện thoại và đăng nhập bằng Google làm phương thức xác thực ban đầu.
- [ASSUMPTION] Các bài đăng sẽ giới hạn ở các vật dụng vật lý thay vì dịch vụ hoặc hàng hóa kỹ thuật số trong v1.
- [ASSUMPTION] Ứng dụng sẽ không xử lý thanh toán hoặc giao hàng trong bản phát hành đầu tiên.

## 10. Các câu hỏi khám phá để tinh chỉnh PRD
Các câu hỏi sau nên được trả lời trước khi bắt đầu lập kế hoạch triển khai:

1. Người dùng mục tiêu ban đầu chính là ai: sinh viên, gia đình, cư dân chung cư, người quan tâm đến môi trường hay một nhóm khác?
2. Những danh mục món đồ nào nên được ưu tiên cho lần ra mắt đầu tiên để tăng tính hữu ích và giảm độ phức tạp?
3. Giá trị cốt lõi của sản phẩm là “chia sẻ miễn phí”, “trao đổi cộng đồng” hay “nhận đồ nhanh gần nơi ở”?
4. Ứng dụng nên nhấn mạnh trải nghiệm khám phá theo bản đồ hay theo luồng tin hơn?
5. Tầng niềm tin tối thiểu chấp nhận được cho v1 là gì: chỉ xác minh bằng số điện thoại, xác minh hồ sơ hay tính năng đánh giá cơ bản?
6. Người tặng có nên được phép thiết lập khung thời gian nhận đồ hay chỉ ghi chú chung về thời gian sẵn sàng?
7. Bạn muốn ứng dụng chỉ hỗ trợ “yêu cầu để nhận” hay cũng hỗ trợ tương tác “đề xuất tặng” từ phía người nhận?
8. Mức độ kiểm duyệt và hỗ trợ an toàn nào là thực tế cho lần ra mắt: xem xét thủ công, bộ lọc tự động đơn giản hay cả hai?
9. Thông báo nên nhẹ và cục bộ, hay ứng dụng cần hỗ trợ thông báo đẩy ở quy mô lớn?
10. Tính năng bán kính bản đồ quan trọng đến mức nào so với khám phá đơn giản dựa trên danh sách trong bản phát hành đầu tiên?
