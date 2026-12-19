import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'controllers/container_dimension_controller.dart';
import 'screens/page1.dart';
import 'screens/page2.dart';
import 'screens/page3.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ContainerDimensionController(),
      child: const MyApp(),
    ),
  );
}
const String avatarPath = 'assets/loc.jpg';
const String courseName = 'Lập trình ứng dụng cho mobile';
const String logoPath = 'assets/logo_dthu.png';
const String studentMajor = 'Khoa Công nghệ và Kỹ thuật';
const String studentName = 'Nguyễn Lộc';

const String universityName = 'Trường Đại học Đồng Tháp';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hồ sơ cá nhân',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.indigo)),
      initialRoute: '/',
      routes: {
        '/': (_) => const Page1(),
        '/second': (_) => const Page2(),
        '/third': (_) => const Page3(),
      },
    );
  }
}

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.indigo.withValues(alpha: 0.18),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipOval(
              child: Image.asset(
                avatarPath,
                width: 120,
                height: 120,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.account_circle, size: 120),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              studentName,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2559),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              studentMajor,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.indigo),
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 16),
            Image.asset(
              logoPath,
              width: 72,
              height: 72,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.school, size: 72),
            ),
            const SizedBox(height: 12),
            const Text(
              universityName,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            const Text(
              courseName,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}

// class ProfileScreen extends StatelessWidget {
//   const ProfileScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFEEF0F8),
//       appBar: AppBar(title: const Text('Hồ sơ cá nhân'), centerTitle: true),
//       body: const Center(
//         child: SingleChildScrollView(
//           padding: EdgeInsets.all(24),
//           child: ProfileCard(),
//         ),
//       ),
//     );
//   }
// }
