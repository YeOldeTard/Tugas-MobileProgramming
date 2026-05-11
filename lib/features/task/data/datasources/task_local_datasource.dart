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

  Future<List<Task>> getTasksByStatus(String status) async {
    final db = await dbInstance.database;

    final result = await db.query(
      'tasks',
      where: 'status = ?',
      whereArgs: [status],
    );

    return result.map((e) => Task.fromMap(e)).toList();
  }

  Future<List<Task>> sortByDueDate() async {
    final db = await dbInstance.database;

    final result = await db.query(
      'tasks',
      orderBy: 'dueDate ASC',
    );

    return result.map((e) => Task.fromMap(e)).toList();
  }

  Future<List<Task>> sortByPriority() async {
    final db = await dbInstance.database;

    final result = await db.rawQuery('''
      SELECT * FROM tasks
      ORDER BY 
        CASE
          WHEN priority = 'High' THEN 1
          WHEN priority = 'Medium' THEN 2
          WHEN priority = 'Low' THEN 3
        END
    ''');

    return result.map((e) => Task.fromMap(e)).toList();
  }

  Future<int> updateStatus(int id, String status) async {
    final db = await dbInstance.database;

    return await db.update(
      'tasks',
      {'status': status},
      where: 'id = ?',
      whereArgs: [id],
    );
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