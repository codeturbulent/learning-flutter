import 'package:firstapp/data/value_notifier.dart';
import 'package:flutter/material.dart';

class NavbarWidget extends StatelessWidget {
  const NavbarWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: indexSelectedNotifier,
      builder: (context, indexSelected, child) {
        return NavigationBar(
          destinations: [
            NavigationDestination(icon: Icon(Icons.home), label: "Home"),
            NavigationDestination(icon: Icon(Icons.person), label: "Profile"),
          ],
          onDestinationSelected: (value) {
            indexSelectedNotifier.value = value;
          },
          selectedIndex: indexSelected,
        );
      },
    );
  }
}
