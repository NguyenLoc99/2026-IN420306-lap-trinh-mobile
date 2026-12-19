import 'package:flutter_test/flutter_test.dart';

import 'package:my_first_app/main.dart';

void main() {
  testWidgets('Hien thi the ho so ca nhan', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(ProfileCard), findsOneWidget);
    expect(find.text(studentName), findsNWidgets(2));
    expect(find.text(universityName), findsOneWidget);
  });
}
