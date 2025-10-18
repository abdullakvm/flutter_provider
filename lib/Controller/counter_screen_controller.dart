import 'package:flutter/material.dart';

class CounterScreenController with ChangeNotifier {
  int count = 0;
  void incrementcount() {
    count++;
    notifyListeners(); // like setstate in statefull
  }

  void reset() {
    count = 0;
    notifyListeners();
  }
}
