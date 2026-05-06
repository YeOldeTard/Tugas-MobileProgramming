import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/task_cubit.dart';

class TaskFormPage extends StatefulWidget {
  const TaskFormPage({super.key});

  @override
  State<TaskFormPage> createState() => _TaskFormPageState();
}

class _TaskFormPageState extends State<TaskFormPage> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController detailController = TextEditingController();
  final TextEditingController dueDateController = TextEditingController();

  String priority = "Medium";
  String status = "todo";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tambah Task"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // TITLE
              TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: "Nama Task",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 16),

              // DETAIL
              TextField(
                controller: detailController,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: "Detail Task",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 16),

              // PRIORITY
              DropdownButtonFormField<String>(
                value: priority,
                decoration: const InputDecoration(
                  labelText: "Priority",
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                    value: "High",
                    child: Text("High"),
                  ),
                  DropdownMenuItem(
                    value: "Medium",
                    child: Text("Medium"),
                  ),
                  DropdownMenuItem(
                    value: "Low",
                    child: Text("Low"),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    priority = value!;
                  });
                },
              ),

              const SizedBox(height: 16),

              // STATUS
              DropdownButtonFormField<String>(
                value: status,
                decoration: const InputDecoration(
                  labelText: "Status",
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                    value: "todo",
                    child: Text("Todo"),
                  ),
                  DropdownMenuItem(
                    value: "in_progress",
                    child: Text("In Progress"),
                  ),
                  DropdownMenuItem(
                    value: "done",
                    child: Text("Done"),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    status = value!;
                  });
                },
              ),

              const SizedBox(height: 16),

              // DUE DATE
              TextField(
                controller: dueDateController,
                readOnly: true,
                decoration: const InputDecoration(
                  labelText: "Due Date",
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.calendar_today),
                ),
                onTap: () async {
                  final pickedDate = await showDatePicker(
                    context: context,
                    firstDate: DateTime(2024),
                    lastDate: DateTime(2030),
                    initialDate: DateTime.now(),
                  );

                  if (pickedDate != null) {
                    dueDateController.text =
                        pickedDate.toString().split(' ')[0];
                  }
                },
              ),

              const SizedBox(height: 24),

              // BUTTON
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    final title = titleController.text.trim();
                    final detail = detailController.text.trim();

                    if (title.isNotEmpty) {
                      context.read<TaskCubit>().addTask(
                            title,
                            detail,
                            priority,
                            dueDateController.text,
                            status,
                          );

                      Navigator.pop(context);
                    }
                  },
                  child: const Text("Simpan"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}