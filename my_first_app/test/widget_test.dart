import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:my_first_app/controllers/container_dimension_controller.dart';
import 'package:my_first_app/main.dart';

Widget app() => ChangeNotifierProvider(
  create: (_) => ContainerDimensionController(),
  child: const MyApp(),
);

Future<void> tap(WidgetTester tester, String text) async {
  await tester.ensureVisible(find.text(text));
  await tester.tap(find.text(text));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Hien thi the ho so ca nhan', (tester) async {
    await tester.pumpWidget(app());
    await tap(tester, 'Xem bài thực hành 2');

    expect(find.byType(ProfileCard), findsOneWidget);
    expect(find.text(studentName), findsNWidgets(2));
    expect(find.text(universityName), findsOneWidget);
  });

  testWidgets('Dieu huong Page1 -> Page2 -> Page3 -> Page1', (tester) async {
    await tester.pumpWidget(app());
    await tap(tester, 'Sang Page 2');
    await tap(tester, 'Sang Page 3');
    await tap(tester, 'Quay về Page 1');

    expect(find.text('Page 1'), findsOneWidget);
  });

  testWidgets('Cap nhat va kiem tra ban kinh', (tester) async {
    await tester.pumpWidget(app());
    await tap(tester, 'Sang Page 2');

    Future<void> enter(String value) async {
      await tester.enterText(find.byType(TextField), value);
      await tap(tester, 'Cập nhật');
    }

    for (final valid in ['10', '200', '120']) {
      await enter(valid);
      expect(find.text('Bán kính: $valid px'), findsOneWidget);
    }

    for (final invalid in ['9', '201']) {
      await enter(invalid);
      expect(find.text('Bán kính phải từ 10 đến 200'), findsOneWidget);
      expect(find.text('Bán kính: 120 px'), findsOneWidget);
    }

    // Bộ lọc chỉ giữ lại chữ số.
    await enter('a-8b0');
    expect(find.text('Bán kính: 80 px'), findsOneWidget);
  });
}
