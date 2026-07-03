---
title: ShareGanNha Architecture
created: 2026-07-03
updated: 2026-07-03
---

# Kiến trúc hệ thống: ShareGanNha

## 0. Mục đích
Tài liệu này cung cấp kiến trúc hệ thống v1 cho ShareGanNha, xác định các phần chính, quyết định kỹ thuật và ranh giới trách nhiệm giữa ứng dụng Flutter và nền tảng Supabase. Nó trang bị cho đội kỹ thuật một bức tranh rõ ràng về cách dịch các yêu cầu PRD thành một hệ thống có thể triển khai, mở rộng và kiểm soát.

## 1. Tổng quan kiến trúc
ShareGanNha v1 sẽ sử dụng kiến trúc client-server nhẹ với:
- **Flutter** cho ứng dụng di động (iOS/Android).
- **Supabase** làm backend BaaS chính, bao gồm Postgres/PostGIS, Auth, Storage, Realtime và Edge Functions khi cần.
- **PostGIS** để xử lý tìm kiếm địa lý và khám phá bài đăng theo khoảng cách.
- **Row Level Security (RLS)** để bảo vệ dữ liệu người dùng và quyền truy cập vào bài đăng, yêu cầu, hội thoại và tin nhắn.

Kiến trúc này ưu tiên tốc độ phát triển, tính nhất quán và bảo mật mặc định, đồng thời giữ cho phần backend đơn giản bằng cách tận dụng các dịch vụ Supabase sẵn có.

## 2. Phần chính của hệ thống

### 2.1 Ứng dụng Flutter
Ứng dụng di động chịu trách nhiệm:
- xác thực người dùng (số điện thoại, Google).
- thu thập vị trí người dùng và hiển thị bản đồ.
- tạo và quản lý bài đăng.
- gửi yêu cầu nhận đồ.
- mở và gửi tin nhắn chat nội bộ.
- hiển thị danh sách, bản đồ, chi tiết bài đăng và trạng thái yêu cầu.

#### Các module Flutter đề xuất
- `auth`: xác thực OTP và Google Sign-In.
- `location`: quyền vị trí, bản đồ, tìm kiếm theo bán kính.
- `listings`: tạo / chỉnh sửa / xóa bài đăng, tải ảnh.
- `requests`: gửi yêu cầu nhận, trạng thái yêu cầu.
- `chat`: hội thoại theo yêu cầu.
- `profile`: hồ sơ người dùng, quản lý tài khoản.
- `sync`: lắng nghe realtime Supabase và xử lý cập nhật trạng thái.

### 2.2 Supabase Backend
Supabase là lõi của tầng dữ liệu và realtime. Nó xử lý:
- xác thực và hồ sơ người dùng.
- lưu trữ dữ liệu bài đăng, yêu cầu, hội thoại và tin nhắn.
- lưu trữ ảnh và media bằng Supabase Storage.
- phát hiện cập nhật realtime bằng Supabase Realtime.
- chính sách truy cập an toàn bằng RLS.
- các xử lý nghiệp vụ bổ sung bằng Edge Functions nếu cần logic phức tạp.

### 2.3 Data Model và RLS
#### 2.3.1 Bảng chính
- `users` (Supabase Auth + metadata)
- `listings`
- `listing_media`
- `requests`
- `conversations`
- `chat_messages`
- `notifications` (tùy chọn)

#### 2.3.2 Mô hình dữ liệu cốt lõi
```sql
create table users (
  id uuid primary key,
  display_name text,
  avatar_url text,
  phone text,
  created_at timestamptz default now()
);

create table listings (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references users(id),
  title text not null,
  description text,
  category text,
  condition text,
  status text not null default 'available',
  location geography(Point, 4326) not null,
  pickup_address text,
  created_at timestamptz not null default now(),
  expires_at timestamptz
);

create table listing_media (
  id uuid primary key default gen_random_uuid(),
  listing_id uuid not null references listings(id) on delete cascade,
  storage_path text not null,
  created_at timestamptz not null default now()
);

create table requests (
  id uuid primary key default gen_random_uuid(),
  listing_id uuid not null references listings(id) on delete cascade,
  sender_id uuid not null references users(id),
  status text not null default 'pending',
  message text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table conversations (
  id uuid primary key default gen_random_uuid(),
  request_id uuid not null references requests(id) on delete cascade,
  listing_id uuid not null references listings(id),
  donor_id uuid not null references users(id),
  receiver_id uuid not null references users(id),
  created_at timestamptz not null default now()
);

create table chat_messages (
  id uuid primary key default gen_random_uuid(),
  conversation_id uuid not null references conversations(id) on delete cascade,
  sender_id uuid not null references users(id),
  content text not null,
  created_at timestamptz not null default now()
);
```

#### 2.3.3 Quy tắc RLS chính
- Người dùng chỉ có thể đọc/chỉnh sửa bài đăng của chính họ hoặc các bài đăng có trạng thái `available` khi điều kiện khám phá được thoả.
- Chỉ Người tặng và Người nhận của `request` mới xem/chỉnh sửa yêu cầu đó.
- Chỉ thành viên hội thoại mới gửi và đọc `chat_messages` của hội thoại đó.
- Bảng `users` không hiển thị thông tin nhạy cảm trừ khi đó là hồ sơ công khai.

### 2.4 Tìm kiếm địa lý và khám phá
Sử dụng **PostGIS** với `geography(Point, 4326)` để thực hiện truy vấn khoảng cách chính xác và hiệu quả.

#### Quyết định chính
- Lưu `location` của bài đăng dưới dạng `geography(Point, 4326)`.
- Tạo chỉ mục GiST trên `listings.location`.
- Dùng `ST_DWithin` để lọc bài đăng `available` trong bán kính 2–5 km.
- Kết hợp bộ lọc trạng thái, danh mục và ngày tạo để duy trì hiệu năng.

#### Ví dụ truy vấn khám phá
```sql
select id, title, category, status, 
  st_distance(location, st_setsrid(st_makepoint($1, $2), 4326)::geography) as distance_meters
from listings
where status = 'available'
  and st_dwithin(location, st_setsrid(st_makepoint($1, $2), 4326)::geography, $3)
order by distance_meters asc
limit 50;
```

### 2.5 Chat thời gian thực và đồng bộ hóa
Chat sử dụng Supabase Realtime với đăng ký trên `chat_messages` theo `conversation_id`.

#### Quy trình chat
- Khi một `request` được chấp nhận, tạo một `conversation` mới.
- Người tặng và người nhận chỉ được phép đọc/ghi trong hội thoại của họ.
- Ứng dụng Flutter nghe realtime cho sự kiện insert trên `chat_messages` trong hội thoại hiện tại.
- Tin nhắn mới được hiển thị ngay khi nhận và lưu trữ lịch sử.

#### Các nguyên tắc
- Đăng ký kênh theo hội thoại, không đăng ký toàn bộ tin nhắn.
- Hủy đăng ký khi rời hội thoại để giảm tải.
- Dùng phân trang theo con trỏ để tải lịch sử chat dài.

## 3. Luồng nghiệp vụ chính

### 3.1 Đăng bài mới
1. Người dùng xác thực.
2. Người dùng mở giao diện tạo bài đăng, nhập tiêu đề, mô tả, danh mục, tình trạng và tải ảnh.
3. Ứng dụng gửi metadata tới Supabase và lưu ảnh vào Storage.
4. Supabase lưu `listing` cùng `location` địa lý.
5. Bài đăng hiển thị trong kết quả khám phá nếu `status = available`.

### 3.2 Khám phá và gửi yêu cầu
1. Người dùng cấp quyền vị trí.
2. Ứng dụng lấy vị trí hiện tại hoặc vị trí tìm kiếm.
3. Gọi truy vấn địa lý Supabase để nhận các `listing` gần đó.
4. Người dùng xem chi tiết bài đăng và gửi `request`.
5. Hệ thống tạo một `request` mới với `status = pending`.

### 3.3 Chấp nhận yêu cầu và chat
1. Người tặng xem `request` và chấp nhận hoặc từ chối.
2. Nếu chấp nhận, tạo `conversation` trò chuyện liên kết tới `request` và `listing`.
3. Người tặng và người nhận dùng chat để xác nhận thời gian, địa điểm và cập nhật trạng thái.
4. Khi hoàn tất, người dùng đánh dấu giao dịch là hoàn tất.

## 4. Phi chức năng và ràng buộc

### 4.1 Bảo mật và quyền riêng tư
- Dùng RLS để tránh lộ dữ liệu giữa người dùng.
- Chỉ chia sẻ vị trí chính xác của bài đăng, không chia sẻ vị trí hiện tại của người dùng khác.
- Yêu cầu OTP / Google Sign-In để giảm tài khoản giả mạo.
- Chặn spam bằng hạn chế tốc độ và chính sách kiểm duyệt.

### 4.2 Hiệu năng và mở rộng
- Giữ xác thực và dữ liệu chính trên Supabase để tránh xây dựng backend riêng cho v1.
- Tối ưu truy vấn địa lý với chỉ mục GiST.
- Giới hạn bán kính tìm kiếm tối đa ở mức 10 km cho v1.
- Dùng phân trang API thay vì tải toàn bộ danh sách bài đăng hoặc tin nhắn.

### 4.3 Khả năng chịu lỗi và trải nghiệm người dùng
- Ứng dụng cần hiển thị trạng thái chờ, lỗi kết nối và thông báo khi không có dữ liệu.
- Cho phép người dùng làm mới kết quả khám phá.
- Xử lý trạng thái vị trí bị từ chối bằng thông báo rõ ràng và lựa chọn nhập địa chỉ thủ công.

## 5. Quyết định và trade-off

### 5.1 Tại sao chọn Supabase + Flutter
- Phát triển nhanh, phù hợp với sản phẩm MVP.
- Supabase đã cung cấp xác thực, database, realtime và storage cùng lúc.
- Flutter cho phép xuất bản iOS/Android từ cùng một codebase.

### 5.2 Giảm thiểu backend riêng
- Không xây dựng dịch vụ REST/GraphQL riêng cho v1 nếu Supabase đáp ứng đủ.
- Chỉ sử dụng Edge Functions khi cần logic server-side an toàn hơn hoặc luồng phức tạp.

### 5.3 Tập trung vào giá trị cốt lõi
- Kéo các tính năng nâng cao ra khỏi v1, chẳng hạn thanh toán, quản lý vận chuyển hoặc hệ thống xếp hạng phức tạp.
- Tập trung vào trải nghiệm chia sẻ nhanh, khám phá theo vị trí và chat nội bộ.

## 6. Định hướng triển khai tiếp theo
- Viết RLS policies cụ thể cho `listings`, `requests`, `conversations` và `chat_messages`.
- Triển khai schema PostGIS và kiểm thử truy vấn `ST_DWithin` với dữ liệu mẫu.
- Xây dựng luồng đăng nhập + tạo bài đăng + khám phá + yêu cầu + chat trong Flutter.
- Thêm kiểm duyệt cơ bản: chặn nội dung lạm dụng và giới hạn số lượng yêu cầu mỗi ngày.

---

*Tài liệu này là kiến trúc hệ thống v1 cho ShareGanNha. Nó được thiết kế để dùng làm nguồn dẫn cho triển khai và kiểm thử hiệu năng.*
