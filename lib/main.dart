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
  List<Map> magazines = [
    {"title": "مجلة السياحة", "image": "I/i1.jpg"},
    {"title": "مجلة التكنولوجيا", "image": "I/i2.jpg"},
    {"title": "مجلة الرياضة", "image": "I/i3.jpg"},
  ];
  bool color1 = true;
  bool color2 = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Color(0xFFFFFFFF),
        body: SafeArea(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: .center,
                children: [
                  MaterialButton(
                    onPressed: () {
                      setState(() {
                        color1 = !color1;
                        color2 = !color1;
                      });
                    },

                    child: Container(
                      height: 42,
                      width: 154,
                      alignment: .center,
                      decoration: BoxDecoration(
                        color: (color1) ? Color(0xFFFFFFFF) : Color(0xFFF3201E),
                        border: Border.all(color: Color(0xFFF3201E)),
                      ),
                      child: Text(
                        "الأخبار",

                        style: TextStyle(
                          color: (color1)
                              ? Color(0xFFF3201E)
                              : Color(0xFFFFFFFF),

                          fontWeight: .w500,
                          fontSize: 16,
                        ),
                        textAlign: .center,
                      ),
                    ),
                  ),
                  MaterialButton(
                    onPressed: () {
                      setState(() {
                        color2 = !color2;
                        color1 = !color2;
                      });
                    },

                    child: Container(
                      height: 42,
                      width: 154,
                      alignment: .center,
                      decoration: BoxDecoration(
                        color: (color2) ? Color(0xFFFFFFFF) : Color(0xFFF3201E),

                        border: Border.all(color: Color(0xFFF3201E)),
                      ),
                      child: Text(
                        "المجلات",

                        style: TextStyle(
                          color: (color2)
                              ? Color(0xFFF3201E)
                              : Color(0xFFFFFFFF),
                          fontWeight: .w500,
                          fontSize: 16,
                        ),
                        textAlign: .center,
                      ),
                    ),
                  ),
                ],
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: GridView(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisExtent: 142,
                      mainAxisSpacing: 2,
                      crossAxisSpacing: 2,
                    ),

                    children: [
                      for (int i = 1; i <= 100; i++)
                        ...List.generate(magazines.length, (i) {
                          return InkWell(
                            onTap: () {},
                            child: Stack(
                              children: [
                                Positioned.fill(
                                  child: Image.asset(
                                    magazines[i]["image"],
                                    fit: BoxFit.fill,
                                    height: 140,
                                    width: 185,
                                  ),
                                ),
                                Positioned(
                                  left: 17,
                                  top: 102,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Color(0xFFF3201E),
                                      border: Border.all(
                                        color: Color(0xFFF3201E),
                                      ),
                                    ),
                                    alignment: .center,
                                    height: 24,
                                    width: 152,
                                    child: Text(
                                      magazines[i]["title"],
                                      style: TextStyle(
                                        color: Color(0xFFFFFFFF),

                                        fontWeight: .w500,
                                        fontSize: 16,
                                      ),
                                      textAlign: .center,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
