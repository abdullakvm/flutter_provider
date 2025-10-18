import 'package:flutter/material.dart';
import 'package:flutter_provider/Controller/color_screen_controller.dart';
import 'package:flutter_provider/Controller/counter_screen_controller.dart';
import 'package:provider/provider.dart';
import 'package:flutter_provider/counter_screen.dart';


void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => CounterScreenController()),
        ChangeNotifierProvider(create: (context) => ColorScreenController(),)
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:  CounterScreen(),
    );
  }
}
// void main() {   in case of using single provider class
//   runApp(
//     ChangeNotifierProvider(
//       create: (context) => CounterScreenController(),
//       child: const MyApp(),
//     ),
//   );
// }