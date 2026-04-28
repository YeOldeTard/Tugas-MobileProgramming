import 'package:autask/core/database/task_database.dart';
import 'package:autask/features/task/data/models/task_model.dart';

class TaskLocalDataSource {
  final dbInstance = TaskDatabase.instance;

  Future<int> createTask(Task task) async {
    final db = await dbInstance.database;
    return await db.insert('tasks', task.toMap());
  }

  Future<List<Task>> getAllTasks() async {
    final db = await dbInstance.database;
    final result = await db.query('tasks');

    return result.map((e) => Task.fromMap(e)).toList();
  }

  Future<int> updateTask(Task task) async {
    final db = await dbInstance.database;
    return await db.update(
      'tasks',
      task.toMap(),
      where: 'id = ?',
      whereArgs: [task.id],
    );
  }

  Future<int> deleteTask(int id) async {
    final db = await dbInstance.database;
    return await db.delete(
      'tasks',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}