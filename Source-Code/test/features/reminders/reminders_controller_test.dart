import 'package:flutter_test/flutter_test.dart';
import 'package:formly_app/features/reminders/reminders.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('RemindersController', () {
    test('adds, toggles, deletes reminders and respects notification prefs',
        () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();

      final remStorage = SharedPreferencesRemindersStorage(prefs);
      final controller1 = RemindersController(storage: remStorage);

      controller1.addReminder(
        title: 'Submit Passport renewal',
        kind: ReminderKind.deadline,
        dueAt: DateTime(2027, 1, 15),
        subtitle: 'Due in 3 days',
      );
      controller1.addReminder(
        title: 'Finish KYC checklist',
        kind: ReminderKind.checklist,
        dueAt: DateTime(2027, 1, 12),
      );
      expect(controller1.activeCount, 2);

      controller1.setDeadlineReminders(false);
      expect(controller1.activeCount, 1);

      controller1.setNotificationsEnabled(false);
      expect(controller1.activeCount, 0);

      controller1.setNotificationsEnabled(true);
      controller1.setDeadlineReminders(true);
      controller1.setLeadTimeHours(48);
      controller1.dispose();

      // Re-create from SharedPreferences to verify local persistence.
      final controller2 = RemindersController(storage: remStorage);
      addTearDown(controller2.dispose);

      expect(controller2.reminders.length, 2);
      expect(controller2.preferences.leadTimeHours, 48);
      expect(controller2.activeCount, 2);

      final firstId = controller2.reminders.first.id;
      controller2.toggleCompleted(firstId);
      expect(controller2.activeCount, 1);

      controller2.deleteReminder(firstId);
      expect(controller2.reminders.length, 1);
    });
  });
}
