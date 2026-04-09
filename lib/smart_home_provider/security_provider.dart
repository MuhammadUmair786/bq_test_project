import 'dart:developer';

import 'package:flutter/material.dart';

class SecurityProvider extends ChangeNotifier {
  bool _isAlarmArmed = false;
  int _securityLogs = 0;

  bool get isAlarmArmed => _isAlarmArmed;
  int get securityLogs => _securityLogs;

  void toggleAlarm() {
    _isAlarmArmed = !_isAlarmArmed;
    _securityLogs++; // Every time we toggle, we add a log entry
    log(
      "🧠 Provider: Alarm is now ${_isAlarmArmed ? 'ON' : 'OFF'}. Total Logs: $_securityLogs",
    );
    notifyListeners();
  }
}
