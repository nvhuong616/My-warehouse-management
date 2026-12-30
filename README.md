# NgonMeli Management — bản khởi tạo

## Có gì trong bản này
- Đăng ký/đăng nhập bằng Supabase Auth.
- Hồ sơ sản phẩm, tồn kho, mức tồn tối thiểu, vị trí kho.
- Phiếu nhập, xuất bán, xuất khác, điều chỉnh.
- Ghi nhận hàng hỏng và giá trị thiệt hại.
- Danh sách nhà cung cấp.
- Nhật ký phát triển năng lực quản lý.
- Dashboard cảnh báo cơ bản, top sản phẩm dựa trên phiếu xuất bán.
- Xuất/nhập bản sao lưu JSON thủ công.

## Điều kiện để chạy
Cần một dự án Supabase (có gói miễn phí) và một nơi lưu trữ static miễn phí như GitHub Pages. Vì vậy không phải mua tên miền riêng hoặc thuê hosting trả phí, nhưng vẫn phụ thuộc chính sách và giới hạn của các nhà cung cấp.

## Cài đặt
1. Tạo dự án tại https://supabase.com.
2. Mở SQL Editor, chạy toàn bộ nội dung `supabase_schema.sql`.
3. Trong Project Settings > API, lấy Project URL và anon/public key. Tuyệt đối không dùng `service_role` key ở trình duyệt.
4. Mở `index.html`, nhập URL và anon/public key ở màn hình thiết lập.
5. Tạo tài khoản bằng email/mật khẩu. Có thể cần xác nhận email tùy cài đặt Auth.
6. Để dùng qua internet trên nhiều thiết bị, đưa `index.html` lên GitHub Pages (hướng dẫn trong tài liệu GitHub Pages).

## Sao lưu và giới hạn quan trọng
- Dữ liệu nghiệp vụ nằm trên Supabase, không chỉ nằm trong trình duyệt.
- Nút “Xuất bản sao lưu JSON” tạo bản sao thủ công. Hãy tải về máy và lưu thêm ở nơi độc lập (ví dụ Google Drive).
- Chức năng khôi phục hiện là nhập thêm dữ liệu, không phải ghi đè/khôi phục giao dịch nguyên tử. Tránh nhập cùng một bản sao nhiều lần vì có thể tạo bản ghi trùng.
- Bản này CHƯA có lịch sao lưu tự động độc lập, cảnh báo email, quản lý lô FIFO/FEFO hoàn chỉnh, phân quyền nhiều người, audit log bất biến hoặc đồng bộ bán hàng. Không được coi nút backup thủ công là giải pháp backup tự động.
- Giao dịch cập nhật tồn và ghi lịch sử hiện tách thành hai yêu cầu; trước khi dùng cho vận hành thực tế cần nâng cấp thành PostgreSQL transaction/RPC để tránh lệch số liệu nếu mạng bị ngắt giữa chừng.
- Chưa nhập dữ liệu mẫu để tránh nhầm số liệu giả với dữ liệu thật.

## Các bước nên hoàn thiện tiếp theo
1. RPC giao dịch kho nguyên tử và lịch sử điều chỉnh.
2. Quản lý lô, ngày nhập, hạn sử dụng, FIFO/FEFO.
3. Nhật ký thay đổi và đối soát kiểm kê.
4. Sao lưu tự động độc lập + kiểm thử khôi phục.
5. Import Excel/CSV và báo cáo KPI theo ngày/tuần/tháng.
6. Tối ưu giao diện mobile, ảnh chứng từ và cảnh báo.
