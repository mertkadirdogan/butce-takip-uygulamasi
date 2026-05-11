import 'package:flutter/material.dart';

import 'sayfalar/home.dart';

void main() {
  runApp(const home());
}

class home extends StatelessWidget {
  const home({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Easy Daily App',
      home: Home(),
    );
  }
}
