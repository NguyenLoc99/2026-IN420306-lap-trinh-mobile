import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:my_first_app/screens/user_screen.dart';
import 'package:my_first_app/services/database_service.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  /// sqflite chạy ở isolate khác nên phải đợi bằng thời gian thật.
  Future<void> settle(WidgetTester tester) async {
    // Không dùng pumpAndSettle vì vòng quay tải dữ liệu chạy mãi khi chờ.
    for (var i = 0; i < 5; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> freshDb() async {
    final service = DatabaseService();
    await service.close();
    await service.initDatabase(path: inMemoryDatabasePath);
  }

  testWidgets('Them, sua, xoa nguoi dung tren UI', (tester) async {
    await tester.runAsync(() async {
      await freshDb();
      await tester.pumpWidget(const MaterialApp(home: UserScreen()));
      await settle(tester);
      expect(find.text('Chưa có người dùng nào'), findsOneWidget);

      // Thêm
      await tester.tap(find.byType(FloatingActionButton));
      await settle(tester);
      await tester.enterText(find.byType(TextField).at(0), 'An');
      await tester.enterText(find.byType(TextField).at(1), 'an@example.com');
      await tester.enterText(find.byType(TextField).at(2), '20');
      await tester.tap(find.text('Thêm').last);
      await settle(tester);
      expect(find.text('An'), findsOneWidget);
      expect(find.textContaining('Tuổi: 20'), findsOneWidget);

      // Sửa
      await tester.tap(find.byIcon(Icons.edit));
      await settle(tester);
      await tester.enterText(find.byType(TextField).at(2), '21');
      await tester.tap(find.text('Cập nhật'));
      await settle(tester);
      expect(find.textContaining('Tuổi: 21'), findsOneWidget);

      // Xóa
      await tester.tap(find.byIcon(Icons.delete));
      await settle(tester);
      expect(find.text('An'), findsNothing);
    });
  });

  testWidgets('Du lieu khong hop le hien canh bao do', (tester) async {
    await tester.runAsync(() async {
      await freshDb();
      await tester.pumpWidget(const MaterialApp(home: UserScreen()));
      await tester.tap(find.byType(FloatingActionButton));
      await settle(tester);
      await tester.tap(find.text('Thêm').last);
      await tester.pump();
      expect(find.textContaining('Vui lòng nhập đủ'), findsOneWidget);
    });
  });
}
