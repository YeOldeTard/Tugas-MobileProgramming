import 'package:flutter_bloc/flutter_bloc.dart';
import 'task_state.dart';
import '../data/models/task_model.dart';
import '../data/datasources/task_local_datasource.dart';
import '../data/repositories/task_repository.dart';

class TaskCubit extends Cubit<TaskState> {
  final TaskRepository repository;

  TaskCubit()
      : repository = TaskRepository(TaskLocalDataSource()),
        super(TaskInitial());

  Future<void> loadTasks() async {
    emit(TaskLoading());

    try {
      final tasks = await repository.getTasks();
      emit(TaskLoaded(tasks));
    } catch (e) {
      emit(TaskError("Gagal load data"));
    }
  }

  Future<void> sortByPriority() async {
    emit(TaskLoading());

    try {
      final tasks = await repository.sortByPriority();
      emit(TaskLoaded(tasks));
    } catch (e) {
      emit(TaskError("Gagal sort priority"));
    }
  }

  Future<void> sortByDueDate() async {
    emit(TaskLoading());

    try {
      final tasks = await repository.sortByDueDate();
      emit(TaskLoaded(tasks));
    } catch (e) {
      emit(TaskError("Gagal sort due date"));
    }
  }

  Future<void> filterByStatus(String status) async {
    emit(TaskLoading());

    try {

      // ALL TASK
      if (status == "all") {
        final tasks = await repository.getTasks();
        emit(TaskLoaded(tasks));
        return;
      }

      // FILTER STATUS
      final tasks = await repository.getTasksByStatus(status);

      emit(TaskLoaded(tasks));

    } catch (e) {
      emit(TaskError("Gagal filter status"));
    }
  }

  Future<void> addTask(String title, String detail, String priority, String dueDate, String status) async {
    await repository.addTask(
      Task(title: title, description: detail, priority: priority, dueDate: dueDate, status: status),
    );
    await loadTasks();
  }

  Future<void> changeStatus(int id, String status) async {

    await repository.updateStatus(id, status);

    await loadTasks();
  }

  Future<void> updateTask(Task task) async {
    await repository.updateTask(task);
    await loadTasks();
  }

  Future<void> deleteTask(int id) async {
    await repository.deleteTask(id);
    await loadTasks();
  }
}