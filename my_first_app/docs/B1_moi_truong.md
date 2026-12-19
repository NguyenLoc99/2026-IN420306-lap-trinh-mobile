# B1 - Cài đặt SDK và biến môi trường

Kết quả `flutter doctor` trên máy thực hành (Windows 11):

```
[√] Flutter (Channel stable, 3.50.1)
[√] Windows Version (Windows 11 or higher)
[√] Android toolchain - develop for Android devices (Android SDK version 36.0.0)
[√] Chrome - develop for the web
[√] Connected device
[√] Network resources

• No issues found!
```

## Cách đã xử lý cảnh báo

- Android SDK nằm trong đường dẫn có khoảng trắng: chép SDK sang `C:\Android\Sdk`, rồi chạy `flutter config --android-sdk C:\Android\Sdk` và đặt biến `ANDROID_HOME`.
- Visual Studio thiếu thành phần C++ (chỉ cần cho app Windows): tắt bằng `flutter config --no-enable-windows-desktop`.
