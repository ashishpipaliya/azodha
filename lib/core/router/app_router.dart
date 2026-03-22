import 'package:azodha/features/tasks/presentation/view/task_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
  initialLocation: TaskPage.routeName,
  routes: [
    GoRoute(
      path: TaskPage.routeName,
      name: TaskPage.routeName,
      builder: (context, state) => const TaskPage(),
    ),
  ],
  errorBuilder: (context, state) =>
      Scaffold(body: Center(child: Text("404 Not found"))),
);
