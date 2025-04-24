
import 'package:flutter/material.dart';
import 'package:todo_app_ajijulhoque/presentation/ui/home_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: "flutter_assignment_m10",
      home: HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}