import 'package:firstapp/view/widget_tree.dart';
import 'package:firstapp/view/widgets/hero_widget.dart';
import 'package:flutter/material.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  TextEditingController? nameval = TextEditingController(text: "no text");
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(15.0),

        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Hero(tag: "hero1", child: HeroWidget()),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return WidgetTree();
                      },
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(fixedSize: Size(200, 50)),
                child: Text("Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
