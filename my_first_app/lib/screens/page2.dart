import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../controllers/container_dimension_controller.dart';
import 'page3.dart';

/// Trang trung gian (route '/second'): đổi kích thước hình tròn.
class Page2 extends StatefulWidget {
  const Page2({super.key});

  @override
  State<Page2> createState() => _Page2State();
}

class _Page2State extends State<Page2> {
  final _radiusController = TextEditingController();
  String? _errorText;

  @override
  void dispose() {
    _radiusController.dispose();
    super.dispose();
  }

  void _update() {
    final controller = context.read<ContainerDimensionController>();
    final error = controller.validateRadius(_radiusController.text);
    setState(() => _errorText = error);
    if (error == null) {
      controller.updateRadius(double.parse(_radiusController.text));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Page 2')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Consumer<ContainerDimensionController>(
              builder: (context, controller, child) => Column(
                children: [
                  // Thu nhỏ khi hình rộng hơn màn hình để không bị méo.
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Container(
                      key: const Key('circle'),
                      width: controller.radius * 2,
                      height: controller.radius * 2,
                      decoration: const BoxDecoration(
                        color: Colors.indigo,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text('Bán kính: ${controller.radius.round()} px'),
                ],
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _radiusController,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: InputDecoration(
                labelText: 'Bán kính (10 - 200)',
                border: const OutlineInputBorder(),
                errorText: _errorText,
              ),
              onSubmitted: (_) => _update(),
            ),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: _update, child: const Text('Cập nhật')),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const Page3()),
              ),
              child: const Text('Sang Page 3'),
            ),
          ],
        ),
      ),
    );
  }
}
