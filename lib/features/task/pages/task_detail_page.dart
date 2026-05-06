import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/task_cubit.dart';

class TaskDetailPage extends StatelessWidget {
  final int id;
  final String title;
  final String detail;
  final String? priority;
  final String? dueDate;
  final String? status;

  const TaskDetailPage({
    super.key,
    required this.id,
    required this.title,
    required this.detail,
    this.priority,
    this.dueDate,
    this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Task"),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () {
              context.read<TaskCubit>().deleteTask(id);
              Navigator.pop(context);
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              detail,
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 20),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Priority : ${priority ?? '-'}"),
                    const SizedBox(height: 8),
                    Text("Due Date : ${dueDate ?? '-'}"),
                    const SizedBox(height: 8),
                    Text("Status : ${status ?? '-'}"),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}