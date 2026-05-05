import 'package:flutter_test/flutter_test.dart';
import 'package:calc_bro/data/repositories/cgpa_repository.dart';
import 'package:calc_bro/data/services/storage_service.dart';
import 'package:calc_bro/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final storageService = StorageService();
    await storageService.init();
    final repository = CgpaRepository(storageService: storageService);

    await tester.pumpWidget(CgpaTrackerApp(repository: repository));
    await tester.pumpAndSettle(const Duration(milliseconds: 500));
    expect(find.text('CGPA Tracker'), findsAny);
  });
}
