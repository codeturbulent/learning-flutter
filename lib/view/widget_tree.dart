import 'package:firstapp/data/value_notifier.dart';
import 'package:firstapp/view/pages/setting_page.dart';
import 'package:flutter/material.dart';

import 'pages/home_page.dart';
import 'pages/profile_page.dart';
import 'widgets/navbar_widgets.dart';

List<Widget> pages = [HomePage(), ProfilePage()];

class WidgetTree extends StatelessWidget {
  const WidgetTree({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: lightModeNotifier,
      builder: (BuildContext context, dynamic lightMode, Widget? child) {
        return Scaffold(
          body: ValueListenableBuilder(
            valueListenable: indexSelectedNotifier,
            builder: (context, indexSelected, child) {
              return pages.elementAt(indexSelected);
            },
          ),
          drawer: Drawer(
            child: Column(
              children: [
                SizedBox(height: 100),
                SizedBox(width: 100, child: Text("Textsfsf")),
              ],
            ),
          ),
          appBar: AppBar(
            actionsPadding: EdgeInsets.only(right: 10),

            actions: [
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return SettingPage(
                          settingtext: "Setting section data given by me",
                        );
                      },
                    ),
                  );
                },
                icon: Icon(Icons.settings),
              ),
              IconButton(
                onPressed: () {
                  lightModeNotifier.value = lightMode == true ? false : true;
                },
                icon: Icon(
                  lightMode == true ? Icons.dark_mode : Icons.light_mode,
                ),
              ),
            ],

            title: Container(
              child: Text(
                "Mera Naya App",
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
            ),
            centerTitle: true,
          ),
          bottomNavigationBar: NavbarWidget(),
        );
      },
    );
  }
}
