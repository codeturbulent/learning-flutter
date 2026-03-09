import 'package:flutter/material.dart';

class HeroWidget extends StatelessWidget {
  const HeroWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Ink(
      height: double.tryParse("500"),
      padding: EdgeInsets.all(20),
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black45,
            offset: Offset(0, 0),
            spreadRadius: 10,
            blurRadius: 100,
          ),
        ],
        color: const Color.fromARGB(166, 255, 255, 255),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 20,
              children: [
                Text("Text", style: TextStyle(fontSize: 21)),
                SizedBox(height: 30, child: VerticalDivider(thickness: 3)),
                Text("Text", style: TextStyle(fontSize: 21)),
              ],
            ),
            Divider(thickness: 3),
          ],
        ),
      ),
    );
  }
}
