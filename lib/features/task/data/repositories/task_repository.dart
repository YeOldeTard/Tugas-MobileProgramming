import 'package:autask/features/task/data/datasources/task_local_datasource.dart';
import 'package:autask/features/task/data/models/task_model.dart';

class TaskRepository {
  final TaskLocalDataSource localDataSource;

  TaskRepository(this.localDataSource);

  Future<void> addTask(Task task) async {
    await localDataSource.createTask(task);
  }

  Future<List<Task>> getTasks() async {
    return await localDataSource.getAllTasks();
  }

  Future<void> updateTask(Task task) async {
    await localDataSource.updateTask(task);
  }

  Future<void> deleteTask(int id) async {
    await localDataSource.deleteTask(id);
  }
}