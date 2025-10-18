import 'package:flutter/material.dart';

class ColorScreenController with ChangeNotifier {
  Color? sccolor;

  List<Color> colorlist = [
    Colors.black,
    Colors.blueAccent,
    Colors.redAccent,
    Colors.yellowAccent,
    Colors.greenAccent,
    Colors.orangeAccent,
  ];

  void scaffoldColor(int index) {
    sccolor = colorlist[index];
    notifyListeners();
  }
}
