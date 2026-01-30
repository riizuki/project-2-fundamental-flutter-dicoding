import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:restaurant_submission/data/services/reminder_service.dart';

class ReminderProvider extends ChangeNotifier {
  static const String _reminderKey = 'daily_reminder_enabled';
  bool _reminderEnabled = false;
  final bool _isLoading = false;
  final ReminderService _reminderService = ReminderService();
  bool get reminderEnabled => _reminderEnabled;
  bool get isLoading => _isLoading;
  ReminderProvider() {
    _initReminder();
  }
  Future<void> _initReminder() async {
    final prefs = await SharedPreferences.getInstance();
    _reminderEnabled = prefs.getBool(_reminderKey) ?? false;
    notifyListeners();
  }

  Future<void> init() async {
    await _initReminder();
  }

  Future<void> toggleReminder() async {
    _reminderEnabled = !_reminderEnabled;
    await _setReminderState(_reminderEnabled);
  }

  Future<void> setReminder(bool value) async {
    _reminderEnabled = value;
    await _setReminderState(value);
  }

  Future<void> _setReminderState(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_reminderKey, enabled);
    if (enabled) {
      await _reminderService.enableReminder();
    } else {
      await _reminderService.disableReminder();
    }
    notifyListeners();
  }
}
