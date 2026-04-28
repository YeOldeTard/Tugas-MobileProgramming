import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/task/cubit/task_cubit.dart';
import 'features/task/pages/task_list_page.dart';

void main() {
  runApp(
    BlocProvider(
      create: (_) => TaskCubit()..loadTasks(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TaskListPage(), // Pastikan tidak ada keyword 'const' di sini
    );
  }
}