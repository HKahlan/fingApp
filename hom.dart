import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("User Profil"),
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            width: double.infinity,
            child: Column(
              crossAxisAlignment:CrossAxisAlignment.end,
              children: [
                Stack(
                  alignment: Alignment.bottomRight,


                  children: [
                    CircleAvatar(
                      child: Icon(Icons.person),
                      radius: 50,
                    ),
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: Colors.blue,
                      child: Icon(Icons.edit),

                    )
                  ],
                ),
                Container(
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(" كهلان احمد"),
                      Row(
                        spacing: 5,
                        mainAxisAlignment: MainAxisAlignment.end,
                        textDirection: TextDirection.rtl,
                        children: [
                          Text("kahlanahmed@gmail.com"),
                          Icon(Icons.email)
                        ],
                      )
                    ],
                  ),
                ),
                Divider(),
                // Container(
                //   color: Colors.black,
                //   width: double.infinity,
                //   height: 1,
                // ),
                Container(
                  width: double.infinity,
                  child: Column(
                    spacing: 10,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("المهارات"),
                      Wrap(
                        runSpacing: 5.0,
                        spacing: 5.0,
                        children: [
                          Chip(label: Text("flutter"),
                            backgroundColor: Colors.cyan,
                          ),
                          Chip(label: Text("dart"),
                            backgroundColor: Colors.cyan,
                          ),
                          Chip(label: Text("python"),
                            backgroundColor: Colors.cyan,
                          ),
                          Chip(label: Text("php"),
                            backgroundColor: Colors.cyan,
                          ),
                          Chip(label: Text("c++"),
                            backgroundColor: Colors.cyan,
                          ),
                          Chip(label: Text("flutter"),
                            backgroundColor: Colors.cyan,
                          ),
                          Container(
                            color: Colors.pink,

                            child: TextButton(onPressed: (){}, child:
                            Text("python"),

                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ),
                Divider(),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(" قائمة المهام :"),
                      Expanded(
                        child: ListView(
                          children: [
                            Row(
                              children: [
                                Icon(Icons.check_circle_outline),
                                Text("hhkkkknjttttreeeddd")
                              ],
                            ),
                            Row(
                              children: [
                                Icon(Icons.check),
                                Text("hhkkkknjttttreeeddd")
                              ],
                            ),
                            Row(
                              children: [
                                Icon(Icons.check_circle_outline),
                                Text("hhkkkknjttttreeeddd")
                              ],
                            ),
                            Row(
                              children: [
                                Icon(Icons.check_circle_outline),
                                Text("hhkkkknjttttreeeddd")
                              ],
                            ),
                            Row(
                              children: [
                                Icon(Icons.check),
                                Text("hhkkkknjttttreeeddd")
                              ],
                            ),
                            Row(
                              children: [
                                Icon(Icons.check_circle_outline),
                                Text("hhkkkknjttttreeeddd")
                              ],
                            ),
                            Row(
                              children: [
                                Icon(Icons.check_circle_outline),
                                Text("hhkkkknjttttreeeddd")
                              ],
                            ),
                            Row(
                              children: [
                                Icon(Icons.check),
                                Text("hhkkkknjttttreeeddd")
                              ],
                            ),
                            Row(
                              children: [
                                Icon(Icons.check_circle_outline),
                                Text("hhkkkknjttttreeeddd")
                              ],
                            ),
                            Row(
                              children: [
                                Icon(Icons.check_circle_outline),
                                Text("hhkkkknjttttreeeddd")
                              ],
                            ),
                            Row(
                              children: [
                                Icon(Icons.check),
                                Text("hhkkkknjttttreeeddd")
                              ],
                            ),
                            Row(
                              children: [
                                Icon(Icons.check_circle_outline),
                                Text("hhkkkknjttttreeeddd")
                              ],
                            ),
                            Row(
                              children: [
                                Icon(Icons.check_circle_outline),
                                Text("hhkkkknjttttreeeddd")
                              ],
                            ),
                            Row(
                              children: [
                                Icon(Icons.check),
                                Text("hhkkkknjttttreeeddd")
                              ],
                            ),
                            Row(
                              children: [
                                Icon(Icons.check_circle_outline),
                                Text("hhkkkknjttttreeeddd")
                              ],
                            ),
                            Row(
                              children: [
                                Icon(Icons.check_circle_outline),
                                Text("hhkkkknjttttreeeddd")
                              ],
                            ),
                            Row(
                              children: [
                                Icon(Icons.check),
                                Text("hhkkkknjttttreeeddd")
                              ],
                            ),
                            Row(
                              children: [
                                Icon(Icons.check_circle_outline),
                                Text("hhkkkknjttttreeeddd")
                              ],
                            ),
                            Row(
                              children: [
                                Icon(Icons.check_circle_outline),
                                Text("hhkkkknjttttreeeddd")
                              ],
                            ),
                            Row(
                              children: [
                                Icon(Icons.check),
                                Text("hhkkkknjttttreeeddd")
                              ],
                            ),
                            Row(
                              children: [
                                Icon(Icons.check_circle_outline),
                                Text("hhkkkknjttttreeeddd")
                              ],
                            ),
                            Row(
                              children: [
                                Icon(Icons.check_circle_outline),
                                Text("hhkkkknjttttreeeddd")
                              ],
                            ),
                            Row(
                              children: [
                                Icon(Icons.check),
                                Text("hhkkkknjttttreeeddd")
                              ],
                            ),
                            Row(
                              children: [
                                Icon(Icons.check_circle_outline),
                                Text("hhkkkknjttttreeeddd")
                              ],
                            ),

                          ],
                        ),
                      ),
                    ],
                  ),
                )

              ],
            ),
          ),
        ),
      ),
    );
  }
}
