import 'package:flutter/material.dart';

/// Trang cuối (route '/third').
class Page3 extends StatelessWidget {
  const Page3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Page 3')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // Ngăn xếp đang là Page1 > Page2 > Page3 nên pop hai lần.
            Navigator.pop(context);
            Navigator.pop(context);
          },
          child: const Text('Quay về Page 1'),
        ),
      ),
    );
  }
}
