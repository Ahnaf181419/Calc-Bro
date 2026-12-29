import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:calc_bro/data/models/campus_plan_preferences.dart';
import 'package:calc_bro/data/models/schedule_entry.dart';
import 'package:calc_bro/data/services/storage_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('new preferences do not overwrite an existing schedule', () async {
    SharedPreferences.setMockInitialValues({});
    final storage = StorageService();
    await storage.init();
    final existing = ScheduleEntry(
      title: 'Algorithms',
      dayOfWeek: 1,
      startMinutes: 540,
      endMinutes: 600,
      type: ScheduleEntryType.class_,
    );
    expect(await storage.saveScheduleEntries([existing]), isTrue);
    expect((await storage.loadCampusPlanPreferences()).commuteMinutes, 30);
    const updated = CampusPlanPreferences(commuteMinutes: 65);
    expect(await storage.saveCampusPlanPreferences(updated), isTrue);

    final restarted = StorageService();
    await restarted.init();
    expect((await restarted.loadCampusPlanPreferences()).commuteMinutes, 65);
    expect(await restarted.loadScheduleEntries(), [existing]);
    await restarted.clearAllData();
    expect((await restarted.loadCampusPlanPreferences()).commuteMinutes, 30);
  });
}
