import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:my_first_app/screens/fact_screen.dart';
import 'package:my_first_app/screens/login_screen.dart';
import 'package:my_first_app/screens/register_screen.dart';

/// Chạy test với máy chủ giả, không gọi ra mạng thật.
Future<void> withServer(
  Future<http.Response> Function(http.Request) handler,
  Future<void> Function() body,
) => http.runWithClient(body, () => MockClient(handler));

http.Response json(Object data, [int status = 200]) =>
    http.Response.bytes(utf8.encode(jsonEncode(data)), status);

Future<void> fill(WidgetTester tester, List<String> values) async {
  for (var i = 0; i < values.length; i++) {
    await tester.enterText(find.byType(TextField).at(i), values[i]);
  }
}

void main() {
  testWidgets('FactScreen: waiting, data, refresh, loi mang', (tester) async {
    var calls = 0;
    await withServer(
      (request) async {
        calls++;
        if (calls == 3) throw http.ClientException('offline');
        return json({'fact': 'Fact $calls'});
      },
      () async {
        await tester.pumpWidget(const MaterialApp(home: FactScreen()));
        expect(find.byType(CircularProgressIndicator), findsOneWidget);
        await tester.pumpAndSettle();
        expect(find.text('Fact 1'), findsOneWidget);

        await tester.tap(find.byType(FloatingActionButton));
        await tester.pumpAndSettle();
        expect(find.text('Fact 2'), findsOneWidget);

        await tester.tap(find.byType(FloatingActionButton));
        await tester.pumpAndSettle();
        expect(find.textContaining('Không kết nối được'), findsOneWidget);
      },
    );
  });

  testWidgets('Dang nhap that bai hien canh bao', (tester) async {
    await withServer(
      (request) async => json({'error': 'user not found'}, 400),
      () async {
        await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
        await fill(tester, ['a@example.com', 'test-pass']);
        await tester.tap(find.widgetWithText(ElevatedButton, 'Đăng nhập'));
        await tester.pumpAndSettle();
        expect(find.text('user not found'), findsOneWidget);
        expect(find.byType(FactScreen), findsNothing);
      },
    );
  });

  testWidgets('Dang nhap thanh cong gui toi /api/login', (tester) async {
    http.Request? posted;
    await withServer(
      (request) async {
        if (request.method == 'GET') return json({'fact': 'Meo'});
        posted = request;
        return json({'token': 'abc123'});
      },
      () async {
        await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
        await fill(tester, ['eve.holt@reqres.in', 'cityslicka']);
        await tester.tap(find.widgetWithText(ElevatedButton, 'Đăng nhập'));
        await tester.pumpAndSettle();
        expect(posted!.url.toString(), 'https://reqres.in/api/login');
        expect(find.text('Tài khoản: eve.holt@reqres.in'), findsOneWidget);
        expect(find.text('Meo'), findsOneWidget);
      },
    );
  });

  testWidgets('Dang ky thanh cong chuyen sang FactScreen', (tester) async {
    http.Request? posted;
    await withServer(
      (request) async {
        if (request.method == 'GET') return json({'fact': 'Meo'});
        posted = request;
        return json({'id': 4, 'token': 'QpwL5tke4Pnpja7X4'});
      },
      () async {
        await tester.pumpWidget(const MaterialApp(home: RegisterScreen()));
        await fill(tester, ['eve.holt@reqres.in', 'test-pass']);
        await tester.tap(find.widgetWithText(ElevatedButton, 'Đăng ký'));
        await tester.pumpAndSettle();
        expect(find.byType(FactScreen), findsOneWidget);
        expect(posted!.url.toString(), 'https://reqres.in/api/register');
        expect(find.text('Token: QpwL5tke4Pnpja7X4'), findsOneWidget);
        expect(posted!.headers['Content-Type'], startsWith('application/json'));
        expect(jsonDecode(posted!.body), {
          'email': 'eve.holt@reqres.in',
          'password': 'test-pass',
        });
      },
    );
  });
}
