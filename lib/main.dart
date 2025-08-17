import 'package:flutter/material.dart';

import 'modules/create_an_email/create_an_email.dart';
import 'modules/login_screen/login_screen.dart';
void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  Widget build(BuildContext context) {
    return MaterialApp(
      home: login_screen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

