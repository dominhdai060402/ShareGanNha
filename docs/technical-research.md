# Báo cáo Nghiên cứu Kỹ thuật — ShareGanNha

## Tóm tắt điều hành
ShareGanNha là một ứng dụng di động Flutter kết hợp khám phá món đồ theo vị trí, gửi yêu cầu nhận đồ và trò chuyện trong ứng dụng. Các quyết định kỹ thuật quan trọng nhất cho phiên bản v1 là:

1. Sử dụng PostGIS với cột vị trí theo kiểu geography để thực hiện tìm kiếm lân cận nhanh quanh bán kính 2–5 km.
2. Triển khai chat thời gian thực bằng Supabase Realtime với các đăng ký theo từng hội thoại, Row Level Security (RLS) mạnh mẽ và phân trang theo con trỏ (cursor-based pagination).
3. Ngăn spam và báo cáo giả bằng cơ chế thực thi ở phía máy chủ, xác minh tài khoản, giới hạn tốc độ, chấm điểm lạm dụng và quy trình kiểm duyệt.

Báo cáo này tập trung vào ba lĩnh vực trên và đề xuất một lộ trình triển khai phù hợp với kiến trúc Flutter + Supabase.

---

## 1. Tối ưu hóa truy vấn địa lý cho các món đồ gần đó

### 1.1 Mô tả vấn đề
Ứng dụng cần hiển thị các món đồ trong bán kính 2–5 km quanh vị trí hiện tại của người dùng. Truy vấn phải:
- chính xác,
- đủ nhanh trên thiết bị di động,
- có thể mở rộng khi số lượng bài đăng tăng,
- tương thích với Supabase/Postgres.

### 1.2 Mô hình dữ liệu đề xuất
Cách tiếp cận mặc định tốt nhất là lưu vị trí của bài đăng trong PostGIS bằng một điểm địa lý.

#### Loại lưu trữ đề xuất
- Sử dụng `geography(Point, 4326)` thay vì `geometry` cho các truy vấn khoảng cách gần.
- `geography` sử dụng phép tính trên mặt cầu, phù hợp hơn cho tìm kiếm khoảng cách trong thế giới thực.

#### Ví dụ schema
```sql
create extension if not exists postgis;

create table if not exists listings (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null,
  title text not null,
  status text not null default 'available',
  location geography(Point, 4326) not null,
  created_at timestamptz not null default now()
);

create index if not exists listings_location_gix
on listings using gist (location);
```

### 1.3 Mẫu truy vấn đề xuất
Sử dụng `ST_DWithin` với bán kính tính bằng mét.

#### Ví dụ truy vấn
```sql
select id, title, status
from listings
where status = 'available'
  and st_dwithin(
    location,
    st_setsrid(st_makepoint($1, $2), 4326)::geography,
    $3
  );
```

Trong đó:
- `$1` = kinh độ
- `$2` = vĩ độ
- `$3` = bán kính tính bằng mét (ví dụ 5000 cho 5 km)

### 1.4 Vì sao đây là giải pháp phù hợp nhất
- Đây là tính năng gốc của Postgres/PostGIS.
- Giảm thiểu việc lấy quá nhiều dòng dữ liệu và tính khoảng cách ở phía client.
- Mở rộng tốt hơn nhiều so với việc lọc ở tầng ứng dụng.
- Hoạt động tự nhiên với SQL của Supabase và Edge Functions.

### 1.5 Mẹo tối ưu hiệu năng

#### 1.5.1 Sử dụng chỉ mục GiST
Chỉ mục GiST là bắt buộc cho tìm kiếm không gian. Nếu không có chỉ mục này, truy vấn bán kính sẽ chậm dần khi bảng dữ liệu ngày càng lớn.

#### 1.5.2 Ưu tiên `geography` hơn `geometry`
- `geography` chính xác hơn cho việc tính khoảng cách trên Trái Đất.
- Đây là lựa chọn đúng đắn cho câu hỏi “tìm các món đồ trong khoảng 2–5 km”.

#### 1.5.3 Giữ bán kính trong phạm vi hợp lý
Ứng dụng không nên tìm kiếm trên diện tích quá rộng. Có thể dùng cấu hình thực tế sau:
- bán kính mặc định: 5000 mét,
- bán kính tối thiểu: 2000 mét,
- bán kính tối đa tùy chọn: 10000 mét.

#### 1.5.4 Kết hợp thêm bộ lọc hỗ trợ
Một truy vấn địa lý nên được kết hợp với các bộ lọc khác để giảm kích thước kết quả:
- `status = 'available'`
- `created_at >= now() - interval '90 days'`
- bộ lọc theo danh mục
- bộ lọc theo tình trạng món đồ

#### 1.5.5 Sử dụng phân trang
Không nên trả về toàn bộ các món đồ gần đó cùng lúc. Có thể dùng:
- `limit/offset` cho các trường hợp đơn giản,
- phân trang theo con trỏ để hiệu quả hơn.

### 1.6 Chiến lược tối ưu nâng cao

#### Tùy chọn A: Bộ lọc sơ bộ theo hộp giới hạn
Với một số workload, việc lọc sơ bộ bằng bounding box có thể giảm chi phí trước khi thực hiện phép tính khoảng cách đắt đỏ.

Ví dụ:
```sql
select id, title
from listings
where status = 'available'
  and location && st_expand(st_setsrid(st_makepoint($1, $2), 4326)::geography::geometry, 0.05)
  and st_dwithin(location, st_setsrid(st_makepoint($1, $2), 4326)::geography, $3);
```

Đây là phương án tùy chọn, nhưng có thể hữu ích khi tập dữ liệu trở nên lớn.

#### Tùy chọn B: Geohash hoặc H3 để chia vùng coarse partitioning
Nếu người dùng tăng rất nhanh, việc phân vùng sơ bộ có thể giúp ích. Các lựa chọn phổ biến gồm:
- geohash,
- H3 cells,
- phân vùng theo khu vực hành chính.

Đối với v1, đây không phải là điều cần thiết trừ khi có hàng nghìn bài đăng trong một thành phố.

#### Tùy chọn C: Materialized view cho các khu vực nóng
Nếu ứng dụng trở nên phổ biến ở một vài khu vực đông dân, materialized view về các bài đăng gần đó theo khu vực có thể giảm việc tính toán lặp lại.

### 1.7 Khuyến nghị dành cho Supabase
Trong Supabase, cách làm sạch nhất là:
- tạo extension PostGIS trong cơ sở dữ liệu,
- expose truy vấn thông qua một hàm Postgres hoặc SQL trực tiếp trong Edge Functions,
- giữ truy vấn ở phía máy chủ thay vì lọc ở client Flutter.

Điều này giúp logic nhất quán và tránh để các quy tắc nghiệp vụ nhạy cảm xuất hiện trong ứng dụng.

### 1.8 Khuyến nghị triển khai cho MVP
Đối với ShareGanNha v1, cách triển khai tốt nhất là:
- lưu vị trí bài đăng dưới dạng `geography(Point, 4326)`,
- tạo chỉ mục GiST,
- chạy truy vấn `ST_DWithin` từ cơ sở dữ liệu,
- trả về kết quả theo phân trang,
- cho phép người dùng điều chỉnh bán kính từ 2 km đến 5 km.

---

## 2. Khả năng mở rộng của chat thời gian thực trên Flutter + Supabase

### 2.1 Mô tả vấn đề
Chat thời gian thực cần:
- đáng tin cậy,
- độ trễ thấp,
- an toàn,
- có thể mở rộng khi số lượng hội thoại tăng,
- dễ quản lý trên thiết bị di động.

### 2.2 Kiến trúc đề xuất
Kiến trúc chat nên dựa trên từng hội thoại thay vì “một phòng chung lớn”. Mỗi yêu cầu nhận đồ nên có một luồng hội thoại riêng.

#### Các bảng dữ liệu cốt lõi
```sql
create table if not exists conversations (
  id uuid primary key default gen_random_uuid(),
  listing_id uuid not null,
  donor_id uuid not null,
  receiver_id uuid not null,
  created_at timestamptz not null default now()
);

create table if not exists chat_messages (
  id uuid primary key default gen_random_uuid(),
  conversation_id uuid not null references conversations(id) on delete cascade,
  sender_id uuid not null,
  content text not null,
  created_at timestamptz not null default now()
);

create index if not exists chat_messages_conversation_created_idx
on chat_messages (conversation_id, created_at desc);
```

### 2.3 Vì sao mô hình theo hội thoại hiệu quả
Mô hình một hội thoại cho mỗi yêu cầu là lý tưởng vì:
- ánh xạ trực tiếp vào quy trình giao nhận món đồ,
- hạn chế việc phát tin tới quá nhiều người không liên quan,
- đơn giản hóa quyền truy cập và kiểm duyệt,
- giữ mô hình dữ liệu dễ hiểu.

### 2.4 Best practices với Supabase Realtime

#### 2.4.1 Chỉ đăng ký các kênh liên quan
Không nên đăng ký toàn bộ tin nhắn chat một cách chung chung. Thay vào đó:
- đăng ký cho từng hội thoại,
- hủy đăng ký khi người dùng rời luồng,
- giữ số lượng đăng ký đang hoạt động ở mức vừa phải.

#### 2.4.2 Dùng thay đổi cơ sở dữ liệu để tăng độ tin cậy
Supabase Realtime hoạt động rất tốt với các sự kiện `postgres_changes`. Mẫu phù hợp là:
- lắng nghe insert trên `chat_messages`,
- lọc theo `conversation_id`,
- cập nhật giao diện theo thời gian thực.

#### 2.4.3 Giữ payload tin nhắn nhỏ gọn
Payload không nên có nhiều metadata thừa. Một payload hợp lý nên bao gồm:
- `id`
- `conversation_id`
- `sender_id`
- `content`
- `created_at`

### 2.5 Hướng dẫn triển khai trên Flutter

#### 2.5.1 Dùng bộ nhớ đệm cục bộ
Trên thiết bị di động, caching là rất quan trọng để nâng cao trải nghiệm. Mẫu đề xuất:
- cache tin nhắn gần đây cục bộ bằng SQLite / Hive / Isar,
- hiển thị tin nhắn ngay từ cache,
- đồng bộ tin nhắn mới từ Supabase,
- cập nhật cache khi có insert mới.

#### 2.5.2 Dùng UI optimistic khi gửi tin
Khi người dùng gửi tin nhắn:
- thêm tin nhắn vào UI ngay lập tức,
- gửi tới Supabase,
- nếu máy chủ từ chối thì rollback hoặc đồng bộ lại.

Điều này làm cho chat cảm thấy nhanh ngay cả trên mạng chậm.

#### 2.5.3 Phân trang là bắt buộc
Không nên tải toàn bộ lịch sử chat một lúc. Thay vào đó:
- tải 30–50 tin nhắn mới nhất trước,
- tải tin cũ hơn khi người dùng cuộn lên,
- dùng `created_at` làm con trỏ.

#### 2.5.4 Xử lý kết nối lại một cách mượt mà
Mạng di động thường bị ngắt kết nối. Ứng dụng nên:
- đăng ký lại khi socket kết nối trở lại,
- khôi phục trạng thái mới nhất từ Supabase,
- tránh tạo trùng tin nhắn.

### 2.6 Bảo mật cho chat
Sử dụng chính sách RLS mạnh để chỉ người tham gia mới đọc hoặc ghi được hội thoại.

#### Khái niệm chính sách mẫu
- người dùng chỉ có thể insert tin nhắn vào hội thoại họ là thành viên,
- người dùng chỉ có thể đọc tin nhắn từ các hội thoại họ thuộc về,
- người tặng và người nhận chỉ được truy cập các hội thoại đang hoạt động của họ.

### 2.7 Chiến lược thông báo
Chat thời gian thực nên đi kèm với cơ chế thông báo:
- badge trong ứng dụng cho tin chưa đọc,
- thông báo push cho các hội thoại đang hoạt động,
- loại bỏ trùng thông báo để tránh làm phiền người dùng.

Đối với môi trường production, tốt hơn nên kích hoạt push notifications thông qua Edge Functions thay vì từ client Flutter.

### 2.8 Khuyến nghị mở rộng
Khi số lượng người dùng tăng:
- thêm index cho `(conversation_id, created_at)`,
- lưu trữ archive cho các hội thoại cũ,
- tránh tải toàn bộ lịch sử dài vào bộ nhớ,
- cân nhắc partitioning dữ liệu chat cũ theo ngày nếu khối lượng tin nhắn lớn.

### 2.9 Thiết kế chat MVP đề xuất
Đối với ShareGanNha v1, cách tiếp cận tốt nhất là:
- một hội thoại cho mỗi yêu cầu nhận đồ,
- chỉ hỗ trợ chat văn bản ở giai đoạn đầu,
- đăng ký Realtime theo từng hội thoại,
- cache tin nhắn gần đây ở local,
- phân trang theo con trỏ,
- RLS và kiểm soát truy cập theo người tham gia.

---

## 3. Bảo mật: Ngăn spam, báo cáo món đồ giả và xác minh độ tin cậy của người dùng

### 3.1 Mô hình mối đe dọa
Ứng dụng phải đối mặt với hai kiểu lạm dụng chính:
1. Bài đăng spam và tin giả về món đồ.
2. Báo cáo món đồ giả hoặc có tính phối hợp.

Cả hai đều làm suy giảm niềm tin và khiến nền tảng trở nên không đáng tin.

### 3.2 Ngăn bài đăng spam

#### 3.2.1 Yêu cầu xác thực
Trong v1, chỉ người dùng đã xác thực mới được đăng món đồ.

Tối thiểu đề xuất:
- xác minh bằng số điện thoại hoặc đăng nhập Google,
- hoàn thành hồ sơ cơ bản,
- giới hạn đăng bài tạm thời cho tài khoản mới.

#### 3.2.2 Thực thi rate limit
Áp dụng các giới hạn như:
- số bài đăng tối đa mỗi ngày cho mỗi người dùng,
- số lượng ảnh upload tối đa mỗi ngày,
- số yêu cầu tối đa mỗi giờ,
- thời gian chờ giữa các lần đăng lặp lại.

Các hạn chế này nên được thực thi ở phía máy chủ, không chỉ ở client.

#### 3.2.3 Xác thực nội dung bài đăng
Trước khi bài đăng được xuất bản:
- kiểm tra các trường bắt buộc,
- loại bỏ mô tả trống hoặc không hợp lý,
- yêu cầu ít nhất một hình ảnh,
- kiểm tra kích thước và định dạng ảnh,
- chặn nội dung đáng ngờ hoặc bị cấm.

#### 3.2.4 Phát hiện bài đăng trùng hoặc tái sử dụng
Hệ thống nên gắn cờ:
- tiêu đề gần như giống nhau,
- ảnh giống hệt nhau,
- đăng lại cùng một món đồ bởi cùng một người dùng,
- nhiều bài đăng cùng vị trí và metadata.

#### 3.2.5 Thêm trạng thái kiểm duyệt
Mỗi bài đăng nên có trạng thái kiểm duyệt như:
- `draft`
- `pending_review`
- `approved`
- `rejected`
- `flagged`

Điều này cho phép xem xét thủ công và xây dựng niềm tin dần dần.

#### 3.2.6 Dùng điểm chấm lạm dụng
Gán một điểm tin cậy đơn giản dựa trên:
- thời gian tài khoản tồn tại,
- trạng thái xác minh,
- số lần bị báo cáo,
- tần suất đăng bài,
- các mẫu hành vi đáng ngờ.

Tài khoản có nguy cơ cao có thể bị đưa vào xem xét.

### 3.3 Ngăn báo cáo món đồ giả

#### 3.3.1 Yêu cầu báo cáo phải xác thực
Chỉ người dùng đã đăng nhập mới được phép báo cáo món đồ.

#### 3.3.2 Giới hạn số báo cáo mỗi người dùng
Ngăn lạm dụng bằng cách thực thi:
- một báo cáo cho mỗi món đồ cho mỗi người dùng mỗi 24 giờ,
- phát hiện bùng phát báo cáo,
- hạn chế tạm thời sau nhiều lần báo cáo không hợp lệ.

#### 3.3.3 Dùng lý do báo cáo và bằng chứng
Yêu cầu một lý do cấu trúc như:
- spam,
- nội dung không phù hợp,
- bài đăng gây hiểu nhầm,
- meetup không an toàn,
- gian lận.

Điều này làm cho kiểm duyệt đáng tin cậy hơn.

#### 3.3.4 Phát hiện hành vi lạm dụng phối hợp
Gắn cờ các mẫu hoạt động đáng ngờ như:
- nhiều báo cáo từ cùng một IP/thiết bị,
- cùng một người báo cáo nhiều món đồ không liên quan trong thời gian ngắn,
- nhiều tài khoản báo cáo cùng một món đồ trong thời gian rất ngắn.

#### 3.3.5 Thêm hàng đợi kiểm duyệt
Báo cáo nên tạo một bản ghi để đưa vào dashboard kiểm duyệt. Hàng đợi này nên bao gồm:
- món đồ bị báo cáo,
- người báo cáo,
- lý do,
- thời gian,
- lịch sử liên quan của tài khoản.

#### 3.3.6 Tăng cường xử lý chỉ sau khi đạt ngưỡng
Ví dụ chính sách:
- 1 báo cáo = chờ xem xét,
- 3 báo cáo = tự động gắn cờ cho người kiểm duyệt,
- 5+ báo cáo hoặc vi phạm nghiêm trọng = tạm thời ẩn nội dung và xem xét tài khoản.

### 3.4 Khuyến nghị thực thi phía máy chủ
Tư thế bảo mật tốt nhất là thực thi mọi thứ ở phía máy chủ bằng Supabase Edge Functions hoặc Postgres triggers.

Các kiểm tra nên thực hiện ở phía máy chủ:
- xác minh danh tính người dùng,
- thực thi giới hạn đăng bài/đánh dấu báo cáo,
- kiểm tra bài đăng trùng lặp,
- ghi sự kiện kiểm duyệt vào bảng audit,
- gán điểm tin cậy,
- chặn hoặc khóa tài khoản đáng ngờ.

### 3.5 Các kiểm soát bảo mật đề xuất cho MVP của ShareGanNha
Đối với v1, các kiểm soát sau là thực tế và hiệu quả:
- bắt buộc xác minh bằng số điện thoại hoặc đăng nhập Google khi đăng bài,
- giới hạn tốc độ cho đăng bài và báo cáo,
- kiểm tra nội dung cơ bản và ảnh,
- trạng thái kiểm duyệt cho mỗi bài đăng,
- ngưỡng báo cáo và xem xét thủ công,
- hạn chế tạm thời cho hành vi lạm dụng lặp lại.

---

## 4. Các quyết định về stack kỹ thuật đề xuất cho MVP

### 4.1 Cơ sở dữ liệu
- Supabase Postgres với PostGIS đã bật.
- Dùng `geography(Point, 4326)` cho vị trí.
- Dùng RLS cho kiểm soát truy cập.

### 4.2 Truyền thông thời gian thực
- Supabase Realtime cho chat.
- Một hội thoại cho mỗi yêu cầu.
- Đăng ký theo từng hội thoại.
- Phân trang theo con trỏ cho tin nhắn.

### 4.3 Ứng dụng Flutter
- Dùng cache cục bộ cho lịch sử chat.
- Dùng UI optimistic cho gửi tin.
- Giữ truy vấn bản đồ/danh sách ở phía máy chủ.
- Dùng giải pháp quản lý trạng thái nhẹ như Riverpod, Bloc hoặc Provider.

### 4.4 Logic phía backend
- Dùng Edge Functions cho:
  - xác thực khi đăng bài,
  - xử lý báo cáo,
  - tăng cường kiểm duyệt,
  - phát thông báo.

---

## 5. Lộ trình triển khai thực tế

### Giai đoạn 1 — MVP cốt lõi
- Bổ sung PostGIS và cột vị trí.
- Triển khai truy vấn các món đồ gần nhất bằng `ST_DWithin`.
- Xây dựng bảng hội thoại và giao diện chat cơ bản.
- Thêm xác thực bằng số điện thoại/Google và giới hạn đăng bài.

### Giai đoạn 2 — Tăng cường độ tin cậy
- Thêm quy trình kiểm duyệt.
- Dùng chấm điểm lạm dụng.
- Thêm loại bỏ trùng báo cáo và tăng cường xử lý.
- Thêm thông báo đẩy cho chat và yêu cầu.

### Giai đoạn 3 — Mở rộng quy mô
- Thêm chiến lược chỉ mục không gian thô nếu cần.
- Dùng partitioning hoặc archive cho lịch sử tin nhắn cũ.
- Mở rộng tự động hóa kiểm duyệt và tín hiệu độ tin cậy.

---

## 6. Khuyến nghị cuối cùng
Cách tiếp cận đáng tin cậy nhất cho ShareGanNha là:

1. Sử dụng PostGIS geography kết hợp chỉ mục GiST cho khám phá theo vị trí.
2. Sử dụng Supabase Realtime với các kênh chat theo hội thoại và được bảo vệ bởi RLS.
3. Thực thi các quy tắc chống spam và lạm dụng báo cáo ở phía máy chủ.
4. Giữ bản phát hành đầu tiên tập trung vào độ tin cậy, tốc độ và kiểm duyệt thay vì các tính năng quá phức tạp.

Những lựa chọn này sẽ tạo nền tảng kỹ thuật vững chắc cho trải nghiệm cốt lõi của ứng dụng, đồng thời vẫn thực tế để xây dựng một MVP.

- Supabase Postgres with PostGIS enabled.
- Use `geography(Point, 4326)` for location.
- Use RLS for access control.

### 4.2 Real-Time Communication
- Supabase Realtime for chat.
- One conversation per request.
- Conversation-scoped subscriptions.
- Cursor-based message pagination.

### 4.3 Flutter App
- Use local caching for chat history.
- Use optimistic UI for message sending.
- Keep the map/list query server-side.
- Use a lightweight state-management solution such as Riverpod, Bloc, or Provider.

### 4.4 Backend Logic
- Use Edge Functions for:
  - posting validation,
  - report handling,
  - moderation escalation,
  - notification fan-out.

---

## 5. Practical Implementation Roadmap

### Phase 1 — Core MVP
- Add PostGIS and location column.
- Implement nearest-items query with `ST_DWithin`.
- Build conversation tables and basic chat UI.
- Add phone/Google auth and posting limits.

### Phase 2 — Hardening
- Add moderation workflows.
- Introduce abuse scoring.
- Add report deduplication and escalation.
- Add push notifications for chat and requests.

### Phase 3 — Scale-Up
- Add coarse spatial indexing strategies if needed.
- Introduce partitioning or archival for old message history.
- Expand moderation automation and trust signals.

---

## 6. Final Recommendations
The most reliable approach for ShareGanNha is:

1. Use PostGIS geography + GiST index for location-based discovery.
2. Use Supabase Realtime with conversation-scoped, RLS-protected chat channels.
3. Enforce spam and report abuse rules on the server side.
4. Keep the first release focused on trust, speed, and moderation rather than overly complex features.

These choices will provide a strong technical foundation for the app’s core experience while remaining realistic for an MVP build.
