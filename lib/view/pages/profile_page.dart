import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  TextEditingController textfeild1 = TextEditingController();
  bool? isChecked = false;
  bool isSwitched = false;
  double sliderValue = 00.2;
  double imgsliderValue = 00.0;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              children: [
                ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        duration: Duration(seconds: 2),
                        content: Text("new messae"),
                        showCloseIcon: true,
                        behavior: SnackBarBehavior.floating,
                        dismissDirection: DismissDirection.startToEnd,
                      ),
                    );
                  },
                  child: Text("Lets Check"),
                ),
                ElevatedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: Text("This is a alert"),
                          content: Text("This text is amazng"),
                          actions: [
                            FilledButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Text("ok"),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: Text("Lets Check"),
                ),
              ],
            ),
            TextField(
              controller: textfeild1,
              decoration: InputDecoration(border: OutlineInputBorder()),
              onEditingComplete: () {
                setState(() {});
              },
            ),
            Text(textfeild1.text),

            CheckboxListTile(
              tristate: true,
              value: isChecked,
              title: Text("ye titla badal le"),
              onChanged: (value) => setState(() {
                isChecked = value;
              }),
            ),
            SwitchListTile.adaptive(
              title: Text("dfsdfsdfsdlokjl;skdjf"),
              value: isSwitched,
              onChanged: (value) => setState(() {
                isSwitched = value;
              }),
            ),
            Slider(
              max: 100,
              divisions: 5,
              value: sliderValue,
              onChanged: (value) => setState(() {
                sliderValue = value;
              }),
            ),
            GestureDetector(
              child: Container(
                padding: EdgeInsets.all(imgsliderValue),
                color: const Color.fromARGB(255, 53, 53, 53),

                child: Image.asset("assets/images/crazyboy.png"),
              ),
              onTap: () {
                setState(() {
                  imgsliderValue = sliderValue;
                });
              },
            ),
            InkWell(
              splashColor: Colors.red,
              child: Container(
                height: 200,
                width: double.infinity,
                color: const Color.fromARGB(183, 0, 0, 0),
              ),
              onTap: () {},
            ),
            // Ink(
            //   height: 300,
            //   width: double.infinity,
            //   color: const Color.fromARGB(31, 187, 41, 41),
            //   child: Ink(
            //     height: 200,
            //     width: 300,
            //     padding: EdgeInsets.all(20),
            //     color: const Color.fromARGB(97, 209, 106, 106),
            //   ),
            // ),
            SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                ElevatedButton(onPressed: () {}, child: Text("Click ME")),

                TextButton(onPressed: () {}, child: Text("Click ME")),

                FilledButton(onPressed: () {}, child: Text("Click ME")),

                OutlinedButton(onPressed: () {}, child: Text("Click ME")),

                CloseButton(onPressed: () {}),

                BackButton(onPressed: () {}),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
