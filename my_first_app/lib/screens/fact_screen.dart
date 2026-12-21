import 'package:flutter/material.dart';

import '../services/api_service.dart';

class FactScreen extends StatefulWidget {
  const FactScreen({super.key, this.email, this.token});

  /// Email và token nhận từ ReqRes sau khi đăng nhập/đăng ký (nếu có).
  final String? email;
  final String? token;

  @override
  State<FactScreen> createState() => _FactScreenState();
}

class _FactScreenState extends State<FactScreen> {
  // Giữ Future trong State để không gọi lại API mỗi lần build.
  late Future<String?> _fact = getRandomFact();

  void _refresh() {
    setState(() {
      // ignore(): lỗi đến trước lần build sau vẫn do FutureBuilder hiển thị.
      _fact = getRandomFact()..ignore();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sự thật ngẫu nhiên')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              if (widget.email != null) ...[
                Card(
                  child: ListTile(
                    leading: const Icon(
                      Icons.verified_user,
                      color: Colors.green,
                    ),
                    title: Text('Tài khoản: ${widget.email}'),
                    subtitle: Text('Token: ${widget.token}'),
                  ),
                ),
                const SizedBox(height: 24),
              ],
              FutureBuilder<String?>(
                future: _fact,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const CircularProgressIndicator();
                  }
                  if (snapshot.hasError) {
                    return Text(
                      '${snapshot.error}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.red),
                    );
                  }
                  return Text(
                    snapshot.data ?? 'Không có dữ liệu',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 20),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _refresh,
        tooltip: 'Làm mới',
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
