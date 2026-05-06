import 'package:autask/features/task/data/datasources/task_local_datasource.dart';
import 'package:autask/features/task/data/models/task_model.dart';

class TaskRepository {
  final TaskLocalDataSource localDataSource;

  TaskRepository(this.localDataSource);

  // CREATE
  Future<void> addTask(Task task) async {
    await localDataSource.createTask(task);
  }

  // READ
  Future<List<Task>> getTasks() async {
    return await localDataSource.getAllTasks();
  }

  // FILTER STATUS
  Future<List<Task>> getTasksByStatus(String status) async {
    return await localDataSource.getTasksByStatus(status);
  }

  // SORT DUE DATE
  Future<List<Task>> sortByDueDate() async {
    return await localDataSource.sortByDueDate();
  }

  // SORT PRIORITY
  Future<List<Task>> sortByPriority() async {
    return await localDataSource.sortByPriority();
  }

  // QUICK STATUS UPDATE
  Future<void> updateStatus(int id, String status) async {
    await localDataSource.updateStatus(id, status);
  }

  // UPDATE
  Future<void> updateTask(Task task) async {
    await localDataSource.updateTask(task);
  }

  // DELETE
  Future<void> deleteTask(int id) async {
    await localDataSource.deleteTask(id);
  }
}