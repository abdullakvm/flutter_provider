import 'package:flutter/material.dart';

class CounterScreenController with ChangeNotifier {
  int count = 100;
  void incrementcount() {
    count++;
    notifyListeners(); // like setstate in statefull
  }
}
