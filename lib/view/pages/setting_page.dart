import 'package:firstapp/data/value_notifier.dart';
import 'package:firstapp/view/pages/welcome_page.dart';
import 'package:flutter/material.dart';

class SettingPage extends StatefulWidget {
  final dynamic settingtext;

  const SettingPage({super.key, required this.settingtext});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Settings"),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 20,
          children: [
            Text(widget.settingtext),
            OutlinedButton(
              onPressed: () {
                indexSelectedNotifier.value = 0;
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return WelcomePage();
                    },
                  ),
                );
              },
              child: Text("Logout"),
            ),
          ],
        ),
      ),
    );
  }
}
