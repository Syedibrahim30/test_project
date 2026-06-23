import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_project/features/users/presentation/pages/home_screen_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'User List App',
      home: HomeScreenView(),
    );
  }
}
