---
title: Trả lời khám phá (41-75) — ShareGanNha
created: 2026-07-03
---

# Trả lời chi tiết cho các câu hỏi 41–75
Dưới đây là phần trả lời chi tiết từ góc nhìn Product Manager + System Architect cho các câu hỏi 41–75.

## 7. Danh mục và dữ liệu món đồ (41–46)

41. Những danh mục nên hỗ trợ ở MVP:
- Chỉ giữ 5–6 danh mục cốt lõi: **Quần áo, Đồ gia dụng, Đồ nội thất, Đồ điện tử, Sách/Văn phòng phẩm, Khác**.

42. Trường dữ liệu riêng cho mỗi danh mục:
- **Không nên.** Dùng bảng `Items` phẳng với các trường chung (Ảnh, Tiêu đề, Mô tả, Danh mục). Các thông số chi tiết để trong phần "Mô tả".

43. Nhập "tình trạng món đồ":
- Có: Dropdown bắt buộc với 3 mức: **Mới / Còn dùng tốt / Có hỏng hóc nhẹ**.

44. Thêm nhãn (Tags/Labels):
- **Bỏ qua** ở phiên bản đầu tiên. Các yêu cầu chi tiết có thể trao đổi trong Chat.

45. Đăng lại (Repost):
- **Rất cần thiết.** Nút "Đăng lại" sao chép dữ liệu `ItemID` cũ sang `ItemID` mới và reset `CreatedAt`.

46. Xử lý bài đăng bị báo cáo:
- **Không ẩn ngay lập tức.** Thiết lập ngưỡng (ví dụ 3 report từ người dùng khác nhau) mới đổi trạng thái sang `PendingReview` (ẩn) và đẩy vào hàng đợi Admin.

## 8. Niềm tin và an toàn (47–54)

47. Mức độ xác minh danh tính tối thiểu:
- **Xác minh qua Số điện thoại (OTP)** là điểm ngọt cho MVP.

48. Hệ thống đánh giá sau giao dịch:
- **Đánh giá 1–5 sao** sau khi giao dịch hoàn tất.

49. Hạn chế quyền đăng bài của user bị chặn/report:
- Áp dụng **Shadowban/Restricted**: User vẫn dùng app nhưng API POST/PUT trả HTTP 403.

50. Tính năng Block và Report:
- **Bắt buộc.** Bảng `BlockedUsers` và thực hiện loại trừ trong truy vấn Feed (Left Anti Join).

51. Lịch sử hoạt động công khai:
- Chỉ hiển thị **Ngày tham gia** và **Số món đồ đã tặng thành công**. Không hiển thị số lần hủy.

52. Lớp "điểm tin cậy":
- MVP chỉ hiển thị **Số sao trung bình**. Thuật toán phức tạp để sau.

53. Tự động kiểm duyệt nội dung đáng ngờ:
- Dùng bộ lọc Regex để phát hiện từ khóa như "giá", "bán", "chuyển khoản", "đặt cọc" và chuyển bài vào `PendingReview`.

54. Quy tắc cho đồ giá trị cao/nhạy cảm:
- Không auto-detect ở MVP. Thay vào đó, hiển thị **Banner cảnh báo đỏ** trong chat: "Tuyệt đối không chuyển khoản tiền cọc phí ship".

## 9. Kiểm duyệt và phòng chống gian lận (55–60)

55. Quy trình kiểm duyệt:
- **Tự động lọc từ khóa trước -> Đăng lên Feed -> Cộng đồng Report -> Admin xử lý.**

56. Đánh dấu bài đăng bị nghi ngờ:
- Phải có Dashboard cho Admin, sắp xếp theo số report giảm dần.

57. Hành vi chặn tự động (Rate Limiting):
- Middleware ở API Gateway:
  - Spam đăng bài: giới hạn 5 bài/10 phút.
  - Spam nhắn tin: cấm nhắn cùng mẫu tin duplicate cho 10 người khác nhau trong 5 phút.

58. Yêu cầu xem lại quyết định kiểm duyệt (Appeal):
- Không làm UI phức tạp. Hiển thị thông báo: "Liên hệ support@sharegannha.com" để yêu cầu xem xét.

59. Lưu lý do từ chối:
- Khi Admin xóa bài, lưu lý do (Dropdown) và gửi Push Notification kèm lý do cho người dùng.

60. Giữ log audit:
- **Bắt buộc.** Ghi log hành động Xóa User, Xóa Bài, Khóa Tài khoản (Ai, khi nào, IP). Lưu trữ phục vụ điều tra pháp lý.

## 10. Bảo mật và quyền riêng tư (61–65)

61. Mức độ chia sẻ vị trí:
- Feed: chỉ hiển thị **vùng gần đúng**.
- Chat: người dùng có thể gửi **vị trí chính xác** qua nút "Share Location".

62. Lưu vị trí lịch sử:
- **Không lưu tracking.** Chỉ lưu `LastKnownLocation` và overwrite.

63. Hiển thị vị trí nhận đồ:
- Tọa độ chính xác chỉ trong Chat dưới dạng "Tin nhắn định vị" giữa 2 bên.

64. Mã hóa tin nhắn (E2E):
- **Không dùng E2E** ở MVP. Dùng HTTPS; cho Admin truy xuất khi cần điều tra.

65. Dữ liệu khi khóa tài khoản:
- **Soft delete** (`IsDeleted=true`). Giữ data ít nhất 90 ngày, sau đó hard-delete bằng background job.

## 11. Trải nghiệm người dùng và UX (66–70)

66. Ưu tiên giao diện:
- **Đăng bài nhanh** là ưu tiên hàng đầu. Nút (+) nổi bật ở giữa bottom bar.

67. Sắp xếp danh sách:
- Thuật toán lai: **Gần nhất -> Mới nhất.**

68. Xử lý khi không có kết quả:
- Hiển thị nút mở rộng tìm kiếm lên 10km hoặc gợi ý các món đồ nổi bật ở khu vực lân cận.

69. Màn hình hoạt động cá nhân:
- Bắt buộc có tab "Hoạt động" gồm "Đồ mình tặng" và "Đồ mình xin".

70. Gắn thông tin món đồ vào Chat:
- Ghim card món đồ phía trên Chat: thumbnail + tiêu đề.

## 12. Mở rộng và vận hành (71–75)

71. Bảng điều khiển Admin:
- Phải có Web Admin nội bộ với chức năng: tra cứu số điện thoại, duyệt report, khóa tài khoản, xem log.

72. Phát hiện gian lận bằng AI/ML:
- Hướng đi tốt nhưng **không làm ở MVP**; dùng rule-based/regex trước.

73. Hỗ trợ nhiều thành phố:
- Khóa cứng app ở 1–2 quận đầu tiên để đảm bảo thanh khoản; mở rộng sau khi có traction.

74. SLA cho vận hành:
- Report liên quan fraud cần xử lý trong **<=4 giờ làm việc**; report spam xử lý trong 24 giờ.

75. Định hướng giá trị cốt lõi:
- Giữ nguyên **"Cho đi và nhận miễn phí"**; tránh chuyển sang mô hình thương mại ngay từ đầu.

---

File này lưu các câu trả lời do bạn cung cấp và các tinh chỉnh nghiệp vụ/kiến trúc thêm bởi Product Manager/System Architect.
