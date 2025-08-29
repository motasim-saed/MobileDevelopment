import 'package:flutter/material.dart';
import 'package:practical1/CreateScreen.dart';
import 'package:practical1/counter_Screen.dart';
import 'package:practical1/forget_Password.dart';

import 'package:practical1/LoginScreen.dart';
import 'package:practical1/masenger_screen.dart';
import 'package:practical1/massengers.dart';
import 'package:practical1/users_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home:CounterScreen());
  }
}


