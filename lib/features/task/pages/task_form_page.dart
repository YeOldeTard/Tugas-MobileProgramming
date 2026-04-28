import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/task_cubit.dart';

class TaskFormPage extends StatelessWidget {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController detailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tambah Task")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(labelText: "Nama Task", border: OutlineInputBorder()),
            ),
            SizedBox(height: 16),
            TextField(
              controller: detailController,
              maxLines: 4,
              decoration: InputDecoration(labelText: "Detail Task", border: OutlineInputBorder()),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final title = titleController.text.trim();
                final detail = detailController.text.trim();

                if (title.isNotEmpty) {
                  context.read<TaskCubit>().addTask(title, detail);
                  Navigator.pop(context);
                }
              },
              child: Text("Simpan"),
            ),
          ],
        ),
      ),
    );
  }
}