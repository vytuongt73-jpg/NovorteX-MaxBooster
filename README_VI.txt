NOVORTEX BOOST — DỰ ÁN BUILD IPA

Đây là dự án iOS SwiftUI và GitHub Actions để tạo IPA unsigned. Chưa phải IPA đã ký.

TÍNH NĂNG THỰC CÓ:
- Màn hình nhập key BloxKid (key được kiểm tra trong app; không phải bảo mật chống sửa đổi).
- Giao diện đen/cyan.
- Đọc trạng thái nhiệt tổng quát do iOS cung cấp (ProcessInfo.thermalState).
- Theo dõi loại kết nối cơ bản (NWPathMonitor).
- Các thẻ hướng dẫn FPS, crash và giới hạn texture.

GIỚI HẠN:
- Không ép xung CPU/GPU, không điều khiển quạt, không ép FPS Roblox.
- Không thể xóa texture/cache riêng Roblox do sandbox iOS.
- VPN chưa được tích hợp vì cần máy chủ VPN thật và entitlement Network Extension. Không hiển thị ping giả.
- iOS không cung cấp nhiệt độ CPU/GPU chính xác cho app thông thường.

BUILD TRÊN GITHUB:
1. Tạo repository mới trên GitHub.
2. Tải lên TOÀN BỘ nội dung thư mục cloud-build (bao gồm thư mục .github).
3. Vào tab Actions, chọn workflow "Build unsigned IPA", nhấn Run workflow.
4. Khi chạy thành công, tải artifact NOVORTEX_BOOST_unsigned_IPA về iPhone.
5. Mở ESign, import IPA unsigned và ký bằng chứng chỉ/provisioning hợp lệ của bạn.

LƯU Ý: GitHub Actions cần bật Actions cho repository. IPA unsigned có thể không cài trực tiếp; phải ký bằng ESign. Không chia sẻ file .p12, mật khẩu hoặc provisioning profile riêng tư.

CẬP NHẬT GIAO DIỆN
- Sau khi nhập đúng key BloxKid, Dashboard có nút OPEN ROBLOX.
- Nút thử mở ứng dụng Roblox bằng URL scheme roblox://; nếu iOS không mở được scheme, sẽ mở https://www.roblox.com/home.
- Thiết bị cần cài Roblox. Nút chỉ mở game, không can thiệp nội bộ hoặc tự động vào một trải nghiệm cụ thể.
