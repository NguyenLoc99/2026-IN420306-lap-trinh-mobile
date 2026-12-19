# B1 - Cài đặt SDK và biến môi trường

Kết quả `flutter doctor` trên máy thực hành (Windows 11):

| Hạng mục | Kết quả |
|---|---|
| Flutter 3.50.1 (stable), Dart 3.14.0 | Đạt |
| Windows | Đạt |
| Android toolchain (SDK 36.0.0) | Cảnh báo: đường dẫn Android SDK có khoảng trắng |
| Chrome | Đạt |
| Visual Studio (build app Windows) | Cảnh báo: thiếu thành phần C++ (không cần cho Android) |
| Thiết bị kết nối, mạng | Đạt |

## Việc còn lại để `flutter doctor` sạch lỗi

- Chuyển Android SDK sang thư mục không có khoảng trắng (ví dụ `C:\Android\Sdk`) rồi chạy `flutter config --android-sdk C:\Android\Sdk`.
- Cài workload "Desktop development with C++" hoặc tắt nền tảng Windows: `flutter config --no-enable-windows-desktop`.
