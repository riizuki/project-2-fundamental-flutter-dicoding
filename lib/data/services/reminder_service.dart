import 'package:shared_preferences/shared_preferences.dart';
import 'package:workmanager/workmanager.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

const String dailyReminderTask = 'daily-reminder-task';

class ReminderService {
  static final ReminderService _instance = ReminderService._internal();
  static const String _reminderKey = 'daily_reminder_enabled';

  late FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin;

  factory ReminderService() {
    return _instance;
  }

  ReminderService._internal();

  Future<void> init() async {
    const AndroidInitializationSettings androidInitializationSettings =
        AndroidInitializationSettings('app_icon');

    const DarwinInitializationSettings iosInitializationSettings =
        DarwinInitializationSettings();

    const InitializationSettings initializationSettings =
        InitializationSettings(
          android: androidInitializationSettings,
          iOS: iosInitializationSettings,
        );

    flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
    await flutterLocalNotificationsPlugin.initialize(initializationSettings);

    await Workmanager().initialize(callbackDispatcher);
  }

  Future<void> enableReminder() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_reminderKey, true);

    await Workmanager().registerPeriodicTask(
      dailyReminderTask,
      dailyReminderTask,
      frequency: const Duration(days: 1),
      initialDelay: _calculateInitialDelay(),
      constraints: Constraints(
        requiresBatteryNotLow: false,
        requiresCharging: false,
        requiresDeviceIdle: false,
      ),
    );
  }

  Future<void> disableReminder() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_reminderKey, false);

    await Workmanager().cancelByTag(dailyReminderTask);
  }

  Future<bool> isReminderEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_reminderKey) ?? false;
  }

  Future<void> showNotification() async {
    const AndroidNotificationDetails androidNotificationDetails =
        AndroidNotificationDetails(
          'daily-reminder-channel',
          'Daily Reminder',
          channelDescription: 'Daily restaurant reminder notification',
          importance: Importance.max,
          priority: Priority.high,
        );

    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidNotificationDetails,
      iOS: DarwinNotificationDetails(),
    );

    await flutterLocalNotificationsPlugin.show(
      0,
      'Restaurant Reminder',
      'Check out our restaurant recommendations!',
      notificationDetails,
    );
  }

  Duration _calculateInitialDelay() {
    final now = DateTime.now();
    var scheduledTime = DateTime(now.year, now.month, now.day, 10, 0);

    if (scheduledTime.isBefore(now)) {
      scheduledTime = scheduledTime.add(const Duration(days: 1));
    }
    return scheduledTime.difference(now);
  }
}

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((taskName, inputData) async {
    if (taskName == dailyReminderTask) {
      final reminderService = ReminderService();
      await reminderService.init();
      await reminderService.showNotification();
      return Future.value(true);
    }
    return Future.value(false);
  });
}
