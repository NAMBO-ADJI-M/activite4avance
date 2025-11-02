import 'package:activite4dclic/screens/prevision_interface.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MonApplication());
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Application Météo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: PrevisionInterface(),
      debugShowCheckedModeBanner: false,
    );
  }
}

