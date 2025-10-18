import 'package:flutter/material.dart';
import 'package:flutter_provider/Controller/counter_screen_controller.dart';
import 'package:flutter_provider/View/multi_provider_colorscreen/color_screen.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class CounterScreen extends StatelessWidget {
  int count = 0;

  CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // controller class object creates here
    // final counterstate = context.watch<CounterScreenController>();  // or we can use consumer
    // final counterstate = Provider.of<CounterScreenController>(context);  // we can use this also
    final counterstateupdate = context.read<CounterScreenController>();
    // final counterstateupdate = Provider.of<CounterScreenController>(context , listen: false);  // we can use this also

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          counterstateupdate.incrementcount();
        },
        child: Icon(Icons.add),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 20,
        children: [
          Center(
            child: Consumer<CounterScreenController>(
              builder: (context, objectofcontroller, child) => Text(
                "Enterd Count = ${objectofcontroller.count.toString()}",
                style: TextStyle(
                  color: Colors.blue,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // Text(   // using context.watch direct object accessing
            //   "Enterd Count = ${counterstate.count.toString()}",
            //   style: TextStyle(
            //     color: Colors.blue,
            //     fontSize: 20,
            //     fontWeight: FontWeight.bold,
            //   ),
            // ),
          ),
          IconButton(
            onPressed: () {
              counterstateupdate.reset();
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ColorScreen()),
              );
            },
            icon: Icon(Icons.restart_alt_outlined),
          ),
        ],
      ),
    );
  }
}
