import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/task_cubit.dart';
import '../cubit/task_state.dart';
import 'task_form_page.dart';
import 'task_detail_page.dart';
import '../data/models/task_model.dart';

class TaskListPage extends StatefulWidget {
  const TaskListPage({super.key});

  @override
  State<TaskListPage> createState() => _TaskListPageState();
}

class _TaskListPageState extends State<TaskListPage> {

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<TaskCubit>().loadTasks();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          "My Task Tugas gw",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,

        actions: [
          IconButton(
            icon: const Icon(Icons.flag),

            onPressed: (){
              context.read<TaskCubit>().sortByPriority();
            },
          ),

          IconButton(
            icon: const Icon(Icons.calendar_today),

            onPressed: (){
              context.read<TaskCubit>().sortByDueDate();
            },
          ),
        ],
      ),

      body: Column(
  children: [

    // FILTER STATUS
    Padding(
      padding: const EdgeInsets.all(10),

      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,

        child: Row(
          children: [

            ElevatedButton(
              onPressed: () {
                context
                    .read<TaskCubit>()
                    .filterByStatus("all");
              },

              child: const Text("All"),
            ),

            const SizedBox(width: 8),

            ElevatedButton(
              onPressed: () {
                context
                    .read<TaskCubit>()
                    .filterByStatus("in_progress");
              },

              child: const Text("In Progress"),
            ),

            const SizedBox(width: 8),

            ElevatedButton(
              onPressed: () {
                context
                    .read<TaskCubit>()
                    .filterByStatus("done");
              },

              child: const Text("Done"),
            ),
          ],
        ),
      ),
    ),

    // CONTENT
    Expanded(
      child: BlocConsumer<TaskCubit, TaskState>(
        listener: (context, state) {
          if (state is TaskError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },

        builder: (context, state) {

          // LOADING
          if (state is TaskLoading) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(
                    width: 50,
                    height: 50,
                    child: CircularProgressIndicator(
                      strokeWidth: 5,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    "Menyiapkan data...",
                    style: TextStyle(
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            );
          }

          // LOADED
          if (state is TaskLoaded) {

            // EMPTY
            if (state.tasks.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.assignment_turned_in_outlined,
                      size: 80,
                      color: Colors.grey[300],
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      "Belum ada task",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              );
            }

            // LIST TASK
            return ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 15),
              itemCount: state.tasks.length,

              itemBuilder: (context, index) {
                final task = state.tasks[index];

                return Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),

                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),

                    title: Text(
                      task.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),

                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        const SizedBox(height: 6),

                        Text(task.description ?? ""),

                        const SizedBox(height: 6),

                        Text(
                          "Priority : ${task.priority}",
                          style: const TextStyle(fontSize: 12),
                        ),

                        Text(
                          "Status : ${task.status}",
                          style: const TextStyle(fontSize: 12),
                        ),

                        Text(
                          "Due : ${task.dueDate}",
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),

                    trailing: PopupMenuButton<String>(
                      onSelected: (value) {
                        if (value == "delete"){
                          context.read<TaskCubit>().deleteTask(task.id!);
                          return;
                        }

                        context.read<TaskCubit>().changeStatus(task.id!, value);
                      },

                      itemBuilder: (context) => [
                        const PopupMenuItem(
                          value: "in_progress",
                          child: Text("In Progress"),
                        ),

                        const PopupMenuItem(
                          value: "done",
                          child: Text("Done"),
                        ),

                        const PopupMenuDivider(),

                        const PopupMenuItem(
                          value: "delete",
                          child: Text("Delete"),
                        ),
                      ],
                    ),

                    // trailing: IconButton(
                    //   icon: const Icon(
                    //     Icons.delete_outline,
                    //     color: Colors.redAccent,
                    //   ),

                    //   onPressed: () {
                    //     context
                    //         .read<TaskCubit>()
                    //         .deleteTask(task.id!);
                    //   },
                    // ),

                    // DETAIL
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => TaskDetailPage(
                            id: task.id!,
                            title: task.title,
                            detail: task.description ?? "",
                            priority: task.priority,
                            dueDate: task.dueDate,
                            status: task.status,
                          ),
                        ),
                      );
                    },

                    // EDIT
                    onLongPress: () {
                      _showEditDialog(context, task);
                    },
                  ),
                );
              },
            );
          }

          // ERROR
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                const Icon(
                  Icons.error_outline,
                  size: 60,
                  color: Colors.orange,
                ),

                const SizedBox(height: 10),

                const Text("Terjadi kesalahan"),

                TextButton(
                  onPressed: () {
                    context.read<TaskCubit>().loadTasks();
                  },
                  child: const Text("Coba Lagi"),
                ),
              ],
            ),
          );
        },
      ),
    ),
  ],
      ),

      // ADD BUTTON
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.blueAccent,
        icon: const Icon(Icons.add),
        label: const Text("Add Task"),

        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const TaskFormPage(),
            ),
          );
        },
      ),
    );
  }

  // EDIT DIALOG
  void _showEditDialog(BuildContext context, Task task) {

    final titleCtrl =
        TextEditingController(text: task.title);

    final detailCtrl =
        TextEditingController(text: task.description);

    showDialog(
      context: context,

      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),

        title: const Text("Edit Task"),

        content: Column(
          mainAxisSize: MainAxisSize.min,

          children: [

            TextField(
              controller: titleCtrl,
              decoration: const InputDecoration(
                labelText: "Judul",
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: detailCtrl,
              decoration: const InputDecoration(
                labelText: "Detail",
              ),
            ),
          ],
        ),

        actions: [

          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
            },
            child: const Text("Batal"),
          ),

          ElevatedButton(
            onPressed: () async {

              await context.read<TaskCubit>().updateTask(
                Task(
                  id: task.id,
                  title: titleCtrl.text,
                  description: detailCtrl.text,
                  priority: task.priority,
                  dueDate: task.dueDate,
                  status: task.status,
                ),
              );

              Navigator.pop(ctx);
            },

            child: const Text("Simpan"),
          ),
        ],
      ),
    );
  }
}