import 'package:flutter/material.dart';
import 'package:x_o/Screens/screen.dart';

import 'Screens/player_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      routes: {
        Screen.routeName: (_) => Screen(),
        PlayerScreen.routeName: (_) => PlayerScreen(),
      },
      home: PlayerScreen(),
    );
  }
}
