import 'package:flutter_test/flutter_test.dart';
import 'package:calc_bro/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const CgpaTrackerApp());
    await tester.pumpAndSettle(const Duration(milliseconds: 500));
    expect(find.text('CGPA Tracker'), findsAny);
  });
}
