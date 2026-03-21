import 'package:flutter/material.dart';

class TaskPage extends StatelessWidget {
  const TaskPage({super.key});

  static String get routeName => "/task";

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text("Task Page")));
  }
}
