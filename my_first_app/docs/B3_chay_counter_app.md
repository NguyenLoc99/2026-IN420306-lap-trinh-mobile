# B3 - Khởi tạo dự án và chạy Counter App

Dự án `my_first_app`, kiểu Application, hỗ trợ Android và iOS.

```powershell
flutter run
```

Nếu Gradle báo `Unable to establish loopback connection`, đặt biến môi trường cho phiên PowerShell rồi chạy lại:

```powershell
$env:JAVA_TOOL_OPTIONS = "-Djdk.net.unixdomain.tmpdir=C:/Users/Public/javatmp"
```

![Counter App](B3_counter_app.png)
