import 'package:firstapp/data/value_notifier.dart';
import 'package:firstapp/view/pages/welcome_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: lightModeNotifier,
      builder: (BuildContext context, dynamic lightMode, Widget? child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.black12,
              brightness: lightMode ? Brightness.light : Brightness.dark,
            ),
          ),
          home: WelcomePage(),
        );
      },
    );
  }
}





// secomd app

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(
//           seedColor: const Color.fromARGB(255, 255, 255, 255),
//           brightness: Brightness.dark,
//         ),
//       ),
//       home: MyHome(),
//     );
//   }
// }

// class MyHome extends StatefulWidget {
//   const MyHome({super.key});

//   @override
//   State<MyHome> createState() => _MyHomeState();
// }

// class _MyHomeState extends State<MyHome> {
//   int selected = 1;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Himashu aoskd"),
//         centerTitle: false,

//         actions: [Icon(Icons.sd_card)],
//         backgroundColor: Color.fromARGB(255, 150, 111, 214),
//       ),
//       drawer: Drawer(
//         child: Column(children: [ListTile(title: Text("fdsff"))]),
//       ),
//       body: selected == 1
//           ? Center(child: Text("text 100"))
//           : Center(child: Text("textdfsdf100")),
//       bottomNavigationBar: NavigationBar(
//         destinations: [
//           NavigationDestination(icon: Icon(Icons.ac_unit), label: "Newd"),
//           NavigationDestination(icon: Icon(Icons.dry_sharp), label: "sdsdf"),
//         ],
//         onDestinationSelected: (value) {
//           setState(() {
//             selected = value;
//           });
//           print(selected);
//         },
//         selectedIndex: selected,
//       ),
//     );
//   }
// }
// first Class
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Flutter First Aopp',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//       ),
//       home: const MyHomePage(title: 'Flutter Demo Home Page'),
//     );
//   }
// }

// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key, required this.title});

//   final String title;

//   @override
//   State<MyHomePage> createState() => _MyHomePageState();
// }

// class _MyHomePageState extends State<MyHomePage> {
//   int _counter = 0;

//   void _incrementCounter() {
//     setState(() {
//       _counter++;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Theme.of(context).colorScheme.inversePrimary,
//         leading: Icon(Icons.menu),
//         title: Text(widget.title),
//       ),
//       body: Container(
//         padding: const EdgeInsets.all(1.0),
//         child: Wrap(
//           children: [
//             // Image.asset(
//             //   "assets/images/crazyboy.png",
//             //   fit: BoxFit.cover,
//             //   width: double.infinity,
//             //   height: 300,
//             // ),
//             Container(child: Center(child: Text('this is my first app'))),
//             ListTile(
//               tileColor: Colors.deepPurpleAccent[100],
//               hoverColor: Colors.deepPurpleAccent[200],
//               leading: Icon(Icons.account_circle, size: 30),
//               title: Text("fdofjsijf"),
//               trailing: Icon(Icons.arrow_forward_ios),
//               onTap: () {
//                 print("ListTile tapped");
//               },
//             ),
//           ],
//         ),
//       ),
      // floatingActionButton: Column(
      //   mainAxisSize: MainAxisSize.min,
      //   children: [
      //     FloatingActionButton(
      //       hoverColor: Color.fromARGB(255, 150, 111, 214),
      //       child: Icon(Icons.new_label),

      //       onPressed: () {
      //         print("sdsdffd");
      //       },
      //     ),
      //     SizedBox(height: 10.0),
      //     FloatingActionButton(
      //       child: Icon(Icons.new_label),

      //       onPressed: () {
      //         print("sdsfd");
      //       },
      //     ),
      //   ],
      // ),

//     );
//   }
// }
