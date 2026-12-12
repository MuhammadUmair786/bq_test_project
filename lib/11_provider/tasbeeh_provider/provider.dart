import 'package:bq_test_project/10_setstate_mini_app/tasbeeh_app/model.dart';
import 'package:flutter/material.dart';

class TasbeehProvider extends ChangeNotifier {
  // Our private list of data
  final List<Tasbeeh> allTasbeehs = [];

  // Logic: Add a new Zikar
  void addZikar(String name, int target) {
    allTasbeehs.add(Tasbeeh(name: name, target: target));
    notifyListeners(); // This triggers the UI to refresh!
  }

  // Logic: Increment count
  void incrementCount(int index) {
    if (allTasbeehs[index].count < allTasbeehs[index].target) {
      allTasbeehs[index].count++;
      notifyListeners();
    }
  }

  // Logic: Reset count
  void resetCount(int index) {
    allTasbeehs[index].count = 0;
    notifyListeners();
  }
}
