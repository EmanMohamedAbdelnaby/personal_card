import 'package:exam/Screen/Edit_profile_screen.dart';
import 'package:flutter/material.dart';



void main() {
  runApp(const PersonalInfoApp());
}

class PersonalInfoApp extends StatelessWidget {
  const PersonalInfoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
      ),
      home: const EditProfileScreen(),
    );
  }
}

