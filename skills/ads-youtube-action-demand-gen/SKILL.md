---
name: ads-youtube-action-demand-gen
description: >-
  Kích hoạt khi: Thương hiệu đã bão hòa tệp Search/Meta và cần mở rộng quy mô tiếp cận khách hàng mới ở tầng giữa phễu (Consideration & Demand Generation). Thiết kế chiến dịch YouTube Ads (Video Action / Demand Gen) chuyển đổi cao với cấu trúc video ABCD (Attract, Brand, Connect, Direct), kết hợp In-feed, Shorts và Discover để mở rộng tệp khách hàng mới. Đầu ra: Checklist đánh giá và chỉnh sửa kịch bản Video theo khung ABCD (nhấn mạnh 5 giây đầu).
---

# Triển khai YouTube Video Action và chiến dịch Demand Gen

> **Nhóm chuyên môn:** Quảng cáo Trả phí Đa kênh (Paid Ads & Growth) | **Repository:** `vbc-official/ads-youtube-action-demand-gen`

## 1. Khi nào kích hoạt
- Thương hiệu đã bão hòa tệp Search/Meta và cần mở rộng quy mô tiếp cận khách hàng mới ở tầng giữa phễu (Consideration & Demand Generation).
- Muốn tận dụng hệ sinh thái YouTube Shorts, In-Stream, Discover và Gmail của Google để tạo nhu cầu và thu Lead/Purchase.
- Video quảng cáo YouTube có tỷ lệ bỏ qua (Skip Rate) sau 5 giây quá cao (> 80%) và không tạo ra chuyển đổi.

## 2. Căn cứ pháp lý & Chuẩn nghiệp vụ
- Khung sáng tạo YouTube ABCD Framework (Attract - Brand - Connect - Direct) được Google kiểm chứng giúp tăng 30% hiệu quả chuyển đổi ngắn hạn.
- Kiến trúc chiến dịch Google Demand Gen (thay thế Video Action Campaign theo lộ trình nâng cấp của Google Ads): kết hợp Video (Shorts, In-Stream, In-Feed) và Image (Discover, Gmail).
- Cơ chế đo lường View-Through Conversion (VTC) và Engaged-View Conversion (EVC - xem >= 10 giây không skip rồi chuyển đổi trong cửa sổ quy đổi).

## 3. Dữ liệu đầu vào cần thu thập
| Thông tin cần có | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Mục tiêu & Trang đích** | Thu Lead, mua hàng Website hay kéo nhận diện có đo lường chuyển đổi; URL Landing Page tương ứng. |
| **Tài sản Video & Hình ảnh** | Video ngang 16:9 (cho In-Stream), video dọc 9:16 (cho YouTube Shorts), ảnh vuông/ngang (cho Discover/In-Feed). |
| **Dữ liệu tệp đối tượng (First-Party)** | Tệp khách đã mua, khách truy cập web, danh sách từ khóa Search thắng để tạo Custom Segment. |
| **Ngân sách & Kỳ vọng CPA/ROAS** | Ngân sách thử nghiệm tối thiểu và mức CPA mục tiêu cho kênh tạo nhu cầu (thường cao hơn Search Brand). |

## 4. Quy trình thực hiện từng bước
### Bước 1: Kiểm tra kịch bản Video theo chuẩn ABCD (5 giây vàng)
  - Attract (0-5s): Mở đầu bằng khung hình chuyển động nhanh, câu hỏi/tình huống gây chú ý trước khi nút 'Skip Ad' xuất hiện ở giây thứ 5.
  - Brand & Connect: Đưa thương hiệu/sản phẩm xuất hiện tự nhiên trong 5 giây đầu và giữ nhịp kể chuyện giải quyết vấn đề; Direct: đặt CTA rõ ràng ở 5 giây cuối kèm thẻ hiển thị URL.

### Bước 2: Thiết lập chiến dịch Demand Gen đa định dạng
  - Chọn mục tiêu Sales hoặc Website Traffic / Leads với chiến lược giá thầu Maximize Conversions (hoặc Target CPA khi đã đủ dữ liệu).
  - Tách Ad Group theo nhóm đối tượng rõ ràng: (1) Custom Segments (những người từng tìm từ khóa High-Intent trên Google Search), (2) Lookalike Segment (2.5%-5% từ tệp khách mua), (3) Retargeting.

### Bước 3: Phân bổ định dạng hiển thị (YouTube Shorts, In-Stream, Discover)
  - Nạp đủ cả Video 16:9 và 9:16 (Shorts) + Bộ ảnh carousel/single image để Demand Gen phân phối tự nhiên trên từng bề mặt.
  - Nếu muốn kiểm soát riêng kênh YouTube Shorts hoặc In-Stream, sử dụng cài đặt kênh hiển thị (Channel Controls) trong Demand Gen.

### Bước 4: Loại trừ vị trí hiển thị rác (Kids Channels & Mobile Apps)
  - Loại trừ các kênh nội dung trẻ em (Made for Kids) và danh mục game/trẻ em để tránh trẻ nhỏ bấm nhầm làm tụt tỷ lệ chuyển đổi.
  - Tắt hiển thị trên màn hình TV (Connected TV) nếu mục tiêu là thu click trực tiếp về Landing Page điền form.

### Bước 5: Đánh giá hiệu quả qua Click + Engaged-View Conversion
  - Theo dõi cả View Rate (>= 25%-30%), CTR (>= 0.5%-0.8% với In-Stream; >= 1.5% với Discover), Engaged-View Conversions và Search Lift (lượng tìm kiếm thương hiệu tăng lên).
  - Kiểm tra hiệu ứng hỗ trợ chéo trên GA4 (Assisted Conversions) thay vì chỉ đánh giá theo Last-Click.

## 5. Công thức & Quy tắc kiểm soát
- Video View Rate chuẩn YouTube In-Stream = Views / Impressions (Mục tiêu >= 25%-30%).
- Ngân sách ngày khuyến nghị cho Demand Gen: >= 10x-15x CPA mục tiêu hoặc tối thiểu $20-$50/ngày/chiến dịch để thuật toán học ổn định.
- Cấu trúc 5 giây đầu Video YouTube: Hook hình ảnh + Vấn đề/Lợi ích + Tên thương hiệu trước khi người dùng kịp bấm Skip.

## 6. Lỗi thường gặp & Checklist nghiệm thu
### Lỗi thực tế cần tránh
- [!] Dùng nguyên video TVC chậm rãi 5 giây đầu toàn logo mờ ảo để chạy YouTube In-Stream, khiến 90% người xem bấm Skip ngay.
- [!] Không loại trừ kênh hoạt hình/thiếu nhi, dẫn đến tỷ lệ click cao từ phụ huynh đưa điện thoại cho con xem nhưng không có đơn hàng.
- [!] Đánh giá YouTube/Demand Gen hoàn toàn bằng Last-Click trong 3 ngày đầu rồi vội vã tắt chiến dịch.

### Checklist đầu ra bắt buộc
- [ ] Checklist đánh giá và chỉnh sửa kịch bản Video theo khung ABCD (nhấn mạnh 5 giây đầu).
- [ ] Cấu trúc chiến dịch Demand Gen kèm phân nhóm Audience Signals (Custom Search Intent + Lookalike).
- [ ] Danh sách loại trừ Placement (Kids channels, TV screens nếu chạy conversion web).
- [ ] Khung báo cáo hiệu quả đa chiều (View Rate, CTR, Click Conversion, Engaged-View, Brand Search Lift).
