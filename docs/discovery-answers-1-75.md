---
title: Trả lời khám phá (1-75) — ShareGanNha
created: 2026-07-03
---

# Trả lời chi tiết cho các câu hỏi 1–75

## 1. Trả lời 1–40

**1. ShareGanNha nên tập trung vào loại giao dịch nào nhiều nhất trong giai đoạn đầu?**

- **Chi tiết nghiệp vụ:** Bắt buộc phải là **cho đi miễn phí**. Việc đưa thêm "trao đổi" hay "phí nhỏ" vào MVP sẽ tạo ra ma sát cực lớn. Tâm lý con người khi "đổi" sẽ sinh ra sự so đo ("món của tôi đắt hơn món của anh"), dẫn đến khó chốt giao dịch. Khi cho đi miễn phí, mọi thứ diễn ra rất nhanh.
- **Góc độ hệ thống:** Giúp bạn cắt giảm hoàn toàn các module phức tạp: không tích hợp cổng thanh toán, không ví điện tử nội bộ, không logic tính toán đối soát hay hoàn tiền. Hệ thống của bạn sẽ nhẹ hơn rất nhiều.

**2. Bạn muốn ứng dụng được xem là gì?**

- **Chi tiết nghiệp vụ:** Hãy định vị là **“Mạng lưới chia sẻ cộng đồng”**. Từ "thị trường" (marketplace) mang lại cảm giác thương mại — người ta sẽ đòi hỏi hình ảnh phải đẹp, mô tả phải chi tiết, đồ phải chất lượng. Từ "mạng lưới chia sẻ" tạo ra sự bao dung: người xin sẵn sàng nhận một món đồ xước xát, người cho không bị áp lực phải "chăm sóc khách hàng".

**3. Giới hạn ở người dùng cá nhân hay mở rộng cho tổ chức?**

- **Chi tiết nghiệp vụ:** MVP chỉ nên tập trung vào **người dùng cá nhân (C2C)**.
- **Góc độ hệ thống:** Nếu đưa tổ chức vào, bạn sẽ phải xây dựng hệ thống phân quyền (RBAC - Role Based Access Control) phức tạp ngay từ đầu. Hơn nữa, tổ chức thường xả đồ số lượng lớn (thanh lý văn phòng), dễ biến bảng tin ứng dụng thành một bãi rác công nghiệp làm chìm nghỉm các bài đăng của người dùng cá nhân.

**4. Phục vụ mục đích “giảm lãng phí” hay “tạo thu nhập”?**

- **Chi tiết nghiệp vụ:** Tuyệt đối tập trung vào thông điệp **“giảm lãng phí”** và "dọn dẹp không gian sống". Động lực cốt lõi của người dùng app này không phải là kiếm vài đồng lẻ, mà là: "Tôi muốn cái tủ này biến khỏi nhà tôi trong chiều nay mà không phải mang cảm giác tội lỗi vì vứt ra thùng rác".

**5. Mô hình mở rộng sau này?**

- **Chi tiết nghiệp vụ:** Khi đã có lượng người dùng lớn, mô hình dễ sinh lời nhất là **Ưu tiên hiển thị (Boost visibility)** (người tặng muốn đẩy bài lên đầu để dọn nhà nhanh hơn) và **Cộng đồng có quản trị riêng** (thu phí B2B từ Ban quản lý chung cư để tạo một group chia sẻ khép kín chỉ dành cho cư dân tòa nhà đó, đảm bảo an ninh).

## 2. Người dùng và phân khúc mục tiêu

**6. Nhóm người dùng chính trong phiên bản đầu tiên?**

- **Chi tiết nghiệp vụ:** **Người sống tại chung cư** và **Sinh viên ở trọ**. Đây là "mỏ vàng" của bạn vì 3 lý do: Mật độ dân cư cực cao (chi phí/khoảng cách đi lấy đồ cực thấp), không gian sống chật hẹp (nhu cầu thải đồ liên tục), và tính cộng đồng cục bộ (nhóm Facebook chung cư/xóm trọ hoạt động rất mạnh).

**7. Mục đích đăng bài chủ yếu?**

- **Chi tiết nghiệp vụ:** Là để **“giúp người khác lấy đồ nhanh”**. Chữ "Nhanh" là từ khóa. Người cho không muốn bị làm phiền, nhắn tin qua lại quá dài. Hệ thống cần tối ưu luồng thông báo Push Notification để giao dịch có thể chốt trong vòng 5 phút.

**8. Khu vực tập trung?**

- **Chi tiết nghiệp vụ:** Tập trung vào **khu vực đông dân cư**. Một ứng dụng chia sẻ vị trí sẽ "chết lâm sàng" nếu người dùng mở app lên và thấy món đồ gần nhất cách 15km. Giai đoạn đầu, hãy giới hạn (hard-code) ứng dụng chỉ hoạt động ở 1-2 quận nội thành cụ thể để test thanh khoản.

**9. Trải nghiệm đăng bài: đơn giản hay chi tiết?**

- **Chi tiết nghiệp vụ:** Phải **cực kỳ đơn giản, ít bước nhất có thể**. Nếu bạn bắt người dùng điền 10 trường thông tin (chiều dài, chiều rộng, chất liệu...), họ sẽ ném món đồ vào sọt rác thay vì đăng lên app.
- **Góc độ hệ thống:** Luồng tối ưu: Chụp 1 ảnh -> Tự động nhận diện danh mục bằng AI (hoặc chọn thủ công 1 chạm) -> Nhập tiêu đề -> Đăng. Background service sẽ lo việc upload ảnh để UI không bị block (chặn).

**10. Ưu tiên “tìm đồ nhanh” hay “khám phá nội dung”?**

- **Chi tiết nghiệp vụ:** Ở giai đoạn đầu, tính **“khám phá nội dung” (lướt feed)** quan trọng hơn. Người dùng thường không lên app với mục đích tìm chính xác một "cái chảo chống dính", mà họ lên để lướt xem "quanh đây có ai cho gì hay không". Hãy thiết kế giao diện dạng Infinite Scroll (cuộn vô tận) như một mạng xã hội.

## 3. Logic vòng đời của món đồ

**11. Các trạng thái của món đồ?**

- **Góc độ hệ thống:** Để kiến trúc database rõ ràng, bạn chỉ cần 4 trạng thái (Enum):

- `Available` (Có sẵn): Hiển thị công khai trên feed.
- `Reserved` (Đã giữ chỗ): Ẩn khỏi feed, đang đợi người đến lấy.
- `Completed` (Hoàn tất): Chuyển vào lịch sử.
- `Canceled/Expired` (Đã hủy/Hết hạn).

**12. Tự động khóa trạng thái khi có yêu cầu?**

- **Chi tiết nghiệp vụ:** **Không tự động khóa**. Một món đồ có thể nhận được 10 yêu cầu xin cùng lúc. Nó chỉ được đổi sang `Reserved` khi người tặng chủ động bấm "Chấp nhận" một người cụ thể.
- **Góc độ hệ thống:** Đây là bài toán *Concurrency* (xử lý đồng thời). Tại backend, khi cập nhật trạng thái sang `Reserved`, cần dùng Transaction hoặc Optimistic Locking để đảm bảo không có 2 người cùng được "Chấp nhận" cho một món đồ duy nhất.

**13. Chấp nhận nhiều người cùng lúc?**

- **Chi tiết nghiệp vụ:** Đối với MVP, hãy giữ luật **một người duy nhất**. Mỗi bài đăng tương ứng với 1 món đồ. Việc thêm logic "số lượng > 1" sẽ làm giao diện hiển thị và quản lý luồng chốt đơn phức tạp lên gấp 3 lần.

**14. Trạng thái khi người nhận hủy yêu cầu?**

- **Chi tiết nghiệp vụ:** **Mở lại ngay lập tức (Rollback)**. Bài đăng tự động nhảy về trạng thái `Available` và xuất hiện lại trên Feed để người khác có thể xin. Đồng thời, hệ thống gửi thông báo cho người tặng: "Người nhận đã hủy hẹn, bài đăng của bạn đã được mở lại".

**15. Tự động hết hiệu lực?**

- **Chi tiết nghiệp vụ:** **Có**. Thiết lập thời gian sống (TTL - Time to Live) cho bài đăng là **14 ngày**.
- **Góc độ hệ thống:** Sử dụng Cronjob/Background Worker trên server quét mỗi đêm. Những bài đăng quá hạn sẽ tự động chuyển sang `Expired`. Việc này giữ cho Database nhẹ và Feed luôn chứa các món đồ "sống", tạo cảm giác app luôn hoạt động nhộn nhịp.

**16. Thời gian chờ phản hồi tối đa?**

- **Chi tiết nghiệp vụ:** Tự động hủy yêu cầu sau **48 giờ** nếu người tặng không phản hồi. Điều này giúp giải phóng hạn mức xin đồ (Rate limit) cho người nhận để họ đi xin món khác, tránh cảm giác bị "ngâm" quá lâu.

**17. Lưu trữ sau khi hoàn tất?**

- **Chi tiết nghiệp vụ:** Giữ lại ở **Trạng thái lịch sử (History)**. Không tự động đăng lại vì đồ cũ là duy nhất, đã cho đi là hết. Lịch sử này dùng để làm "Hồ sơ tín nhiệm" (User Profile) khoe rằng: "Tài khoản này đã tặng thành công 50 món đồ".

**18. Đề xuất gia hạn?**

- **Chi tiết nghiệp vụ:** **Có**. Khi bài đăng đạt ngày thứ 13, gửi một Push Notification: "Món đồ của bạn sắp hết hạn. Bạn có muốn giữ nó trên bảng tin thêm 7 ngày không?". Một nút bấm "Gia hạn" gọi API Update lại thời gian tạo (CreatedAt/UpdatedAt) là đủ.

## 4. Quy trình yêu cầu và giao nhận

**19. Giới hạn yêu cầu của người nhận?**

- **Chi tiết nghiệp vụ:** Cần thiết lập **Rate Limiting** (Ví dụ: Chỉ được xin tối đa 5 món/ngày hoặc tối đa 3 yêu cầu đang ở trạng thái Pending). Nếu không có rào cản này, những kẻ trục lợi (xin đồ về bán lại) sẽ dùng bot hoặc tự tay bấm xin toàn bộ đồ trên app, phá nát trải nghiệm của người dùng chân chính.

**20. Nội dung của yêu cầu?**

- **Chi tiết nghiệp vụ:** **Không bắt buộc gõ phím**. Hãy cung cấp các **Mẫu câu trả lời nhanh (Quick Replies)** ngay trên UI (Ví dụ: "Mình qua lấy luôn được không?", "Buổi tối bạn có nhà không?"). Càng ít ma sát lúc xin đồ, tương tác trên app càng cao. Người dùng chỉ cần 1 chạm để gửi yêu cầu.

**21. Người tặng có nên được phép từ chối yêu cầu mà không cần giải thích?**

- **Chi tiết nghiệp vụ:** **Hoàn toàn được phép (chỉ cần bấm Dismiss/Từ chối).** Bạn đang xây dựng một nền tảng "xin-cho" miễn phí, không phải dịch vụ mua bán. Bắt buộc giải thích sẽ tạo rào cản tâm lý, khiến người tặng cảm thấy phiền phức hoặc tội lỗi, dẫn đến việc họ lười dùng app.
- **Góc độ hệ thống:** API xử lý việc này chỉ cần nhận ID của yêu cầu và đổi trạng thái (`status=rejected`) mà không cần Validate trường `reason_text`.

**22. Gửi yêu cầu trước hay sau khi người tặng mở cho phép nhận?**

- **Chi tiết nghiệp vụ:** Gửi yêu cầu **ngay lập tức** khi món đồ ở trạng thái *Có sẵn*. Đừng bắt người tặng phải thực hiện thêm thao tác "Mở cửa nhận đơn". Hệ thống mặc định bài đăng lên là sẵn sàng để người khác bấm "Xin đồ".

**23. Cần bước xác nhận tập trung trước khi chat không?**

- **Chi tiết nghiệp vụ:** **Không cần.** Ngay khi người tặng bấm "Chấp nhận" (Accept) một yêu cầu nào đó, hệ thống hãy mở luôn phòng Chat. Càng sinh ra nhiều bước xác nhận trung gian, tỷ lệ rớt (drop-off) giao dịch càng cao.
- **Góc độ hệ thống:** Khi API Accept được gọi thành công, trigger đồng thời việc tạo `ChatRoom` trong cơ sở dữ liệu và chuyển hướng cả 2 người dùng vào giao diện Chat.

**24. Hỗ trợ đề xuất thời gian/địa điểm nếu không thống nhất được?**

- **Chi tiết nghiệp vụ:** Ở MVP, **không nên làm tính năng này**. Hãy để hai bên tự thương lượng qua tin nhắn. Xây dựng một module tự động xếp lịch (Scheduling/Booking) là quá phức tạp, tốn kém và không thực sự giải quyết đúng "nỗi đau" lớn nhất của giai đoạn đầu.

**25. Quy trình “xác nhận đã nhận đồ” diễn ra thế nào?**

- **Chi tiết nghiệp vụ:** Quyền quyết định hoàn tất giao dịch **nằm ở nút bấm của Người Tặng** ("Tôi đã trao đồ xong"). Nếu bạn đòi hỏi sự xác nhận từ Người Nhận (hoặc từ cả 2 phía), hệ thống sẽ bị treo một đống đơn hàng "Đã giữ chỗ" vì người đi xin lấy được đồ xong thường rất vui vẻ đi về và... quên mở app lên xác nhận.

**26. Xử lý khi giao dịch bị hủy giữa chừng?**

- **Chi tiết nghiệp vụ & Hệ thống:**

1. Trạng thái bài đăng tự động **Rollback (quay về) trạng thái Có sẵn** để người khác tiếp tục xin.
2. Cuộc hội thoại vẫn được lưu lại trong lịch sử (để admin có thể điều tra nếu 1 trong 2 bên báo cáo lừa đảo tiền ship).
3. Ghi một log vào DB: *User A đã hủy giao dịch với User B lúc [Thời gian]*.

## 5. Chat và phối hợp giao nhận

**27. Chat nên bắt đầu từ lúc nào?**

- **Chi tiết nghiệp vụ:** **Chỉ bắt đầu SAU KHI người tặng bấm chấp nhận.** Đây là quy tắc sống còn. Nếu bạn cho phép ai cũng có thể chat với người đăng bài, một bài đăng cho chiếc tủ lạnh có thể nhận 50 tin nhắn rác trong vòng 10 phút. App của bạn sẽ thành thảm họa spam.

**28. Chat có những chức năng gì ở MVP?**

- **Chi tiết nghiệp vụ:** Chỉ cần **Văn bản thuần túy (Text)** và **Chia sẻ Vị trí hiện tại (Share Location)**. Hình ảnh và File không thực sự cần thiết lúc này, lại gây tốn kém chi phí lưu trữ server. Việc gửi vị trí là tối quan trọng để người đi lấy tìm đường đến đúng cửa nhà.

**29. Thông báo Push (Push Notification) hoạt động ra sao?**

- **Chi tiết nghiệp vụ:** Gửi Push cho **tất cả tin nhắn mới** và **sự kiện đổi trạng thái** (Đã chấp nhận, Đã hủy). App giao nhận đồ đòi hỏi tính tức thời (real-time). Nếu lỡ một thông báo, người ta có thể đứng ngoài nắng đợi nhau 30 phút.

**30. Người dùng có cần xem lại lịch sử chat không?**

- **Chi tiết nghiệp vụ:** Có, để tra cứu lại địa chỉ nhà, số điện thoại hoặc làm bằng chứng nếu có xích mích. Hãy gom vào một Tab "Lưu trữ" để phân biệt với các cuộc trò chuyện đang diễn ra.

**31. Xử lý đoạn chat dài/cũ?**

- **Chi tiết nghiệp vụ:** Không cần AI tóm tắt (tốn tiền vô ích). Hệ thống chỉ cần chạy script tự động **Lưu trữ ngầm (Auto-archive)** hoặc xóa mềm các đoạn chat của giao dịch đã đóng quá 60 ngày để làm nhẹ truy vấn load danh sách tin nhắn.

**32. Tính năng báo cáo/khóa (Block) chat riêng biệt?**

- **Chi tiết nghiệp vụ:** **Bắt buộc phải có.** Lừa đảo lớn nhất trên các hội nhóm cho đồ miễn phí là "đòi chuyển khoản tiền cọc phí ship". Ngay trong màn hình chat phải có nút chấm than (!) đỏ để người dùng Report và Block ngay kẻ gian.
- **Góc độ hệ thống:** Khi một user bị Block, kết nối WebSocket giữa 2 người này bị ngắt tức thì, và API chặn gửi tin nhắn hai chiều.

**33. Hộp thoại/Tin nhắn mặc định?**

- **Chi tiết nghiệp vụ:** Rất cần thiết. Trang bị các nút phản hồi nhanh (Quick Replies) như: *"Mình qua lấy luôn nhé", "Cho mình xin định vị", "Bạn tới đâu rồi?"*. Nó giúp giảm số lần gõ phím, tăng tính tiện dụng cực lớn cho những người đang đi xe máy ngoài đường.

## 6. Vị trí và bản đồ

**34. Bán kính tìm kiếm cố định hay linh hoạt?**

- **Chi tiết nghiệp vụ:** Mặc định hãy set ở mức **3 - 5 km** (khoảng cách tối ưu để tiền xăng không đắt hơn giá trị món đồ). Tuy nhiên, cần có một **thanh trượt (Slider)** để người dùng tự do nới rộng bán kính lên tối đa 15-20km (hữu ích cho người ở ngoại ô).

**35. Xử lý khi người dùng tắt GPS?**

- **Chi tiết nghiệp vụ:** Hệ thống không thể hiển thị màn hình trắng. Khi từ chối GPS, app **bắt buộc người dùng phải chọn Phường/Quận hiện tại** từ danh sách (Dropdown). Hệ thống sẽ lấy tọa độ trung tâm của Phường đó làm "Vị trí giả định" (Fallback location) để load bài đăng.

**36. Vị trí dùng để hiển thị "gần bạn" hay lọc phạm vi?**

- **Chi tiết nghiệp vụ:** Ưu tiên số 1 là **sắp xếp theo "Gần bạn nhất"** (Distance-based sorting). Thuật toán load feed phải luôn ưu tiên món đồ cách 500m lên trên món đồ cách 5km.

**37. Lưu trữ/Hiển thị vị trí nhận đồ ra sao?**

- **Chi tiết nghiệp vụ & Bảo mật:** Trên bản đồ công khai, tuyệt đối chỉ hiển thị **Vùng gần đúng** (một vòng tròn mờ bán kính 500m). Tọa độ chính xác chỉ được tiết lộ tự nguyện trong màn hình riêng tư của phòng Chat. Nếu bạn rò rỉ địa chỉ chính xác của người dùng lên mạng public, app của bạn có thể bị gỡ do vi phạm quyền riêng tư.

**38. Cập nhật bài đăng khi đang di chuyển?**

- **Chi tiết nghiệp vụ:** Chỉ cập nhật khi người dùng **chủ động refresh** (kéo màn hình từ trên xuống để tải lại) hoặc ấn nút "Tìm kiếm ở khu vực này".
- **Góc độ hệ thống:** Live-tracking (bám theo GPS liên tục để call API load lại dữ liệu) sẽ tạo ra hàng chục request mỗi giây, làm nghẽn server và hao pin thiết bị di động khủng khiếp.

**39. Đề xuất khi không có kết quả trong bán kính?**

- **Chi tiết nghiệp vụ:** Thay vì hiển thị thông báo "Không có gì ở đây" gây hụt hẫng, hệ thống tự động chạy truy vấn phụ (fallback query), nới bán kính lên 10-15km và hiển thị một section: *"Không tìm thấy đồ trong bán kính 3km. Hãy thử xem các món đồ lân cận sau..."*.

**40. Tìm kiếm theo phường/tuyến đường?**

- **Chi tiết nghiệp vụ:** Ở phiên bản MVP, **chỉ cần tìm theo Bán kính và Danh mục** là đủ vòng lặp giá trị. Việc hỗ trợ tìm theo đường/phố đòi hỏi bạn phải tích hợp các dịch vụ Geocoding (như Google Places API) rất đắt đỏ, và trải nghiệm tìm kiếm dạng text thường không đem lại hiệu quả "khám phá ngẫu nhiên" tốt như vuốt bản đồ.


## 3. Trả lời 41–75 (Gốc)

