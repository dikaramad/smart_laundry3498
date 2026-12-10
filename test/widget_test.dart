import 'package:flutter_test/flutter_test.dart';
import 'package:smart_laundry3498/main.dart';

void main() {
  testWidgets('Welcome screen tampil', (WidgetTester tester) async {
    await tester.pumpWidget(const SmartLaundryApp());
    expect(find.text('Masuk'), findsOneWidget);
  });
}
