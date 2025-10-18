import 'package:flutter/material.dart';
import 'package:flutter_provider/Controller/color_screen_controller.dart';
import 'package:provider/provider.dart';

class ColorScreen extends StatelessWidget {
  const ColorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final containercolor = context.watch<ColorScreenController>();
    return Scaffold(
      backgroundColor: containercolor.sccolor,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: List.generate(
            5,
            (index) => InkWell(
              onTap: () {
                context.read<ColorScreenController>().scaffoldColor(index); // no need to create object becuase of its ued in only one place
              },
              child: Container(
                height: 70,
                color: containercolor.colorlist[index],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
