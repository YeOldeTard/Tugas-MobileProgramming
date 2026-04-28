import 'package:flutter_bloc/flutter_bloc.dart';
import 'task_state.dart';

class TaskCubit extends Cubit<TaskState> {
  TaskCubit() : super(TaskInitial());

  List<Map<String, String>> taskList = [];

  void loadTasks() async {
    emit(TaskLoading());
    await Future.delayed(const Duration(seconds: 30));

    try {
      emit(TaskLoaded(List.from(taskList)));
    } catch (e) {
      emit(TaskError("Gagal load data"));
    }
  }

  void addTask(String title, String detail) {
    taskList.add({
      "title": title,
      "detail": detail,
    });
    emit(TaskLoaded(List.from(taskList)));
  }

  void updateTask(int index, String title, String detail) {
    if (index >= 0 && index < taskList.length) {
      taskList[index] = {
        "title": title,
        "detail": detail,
      };
      // Emit state baru dengan list yang baru agar UI me-render ulang
      emit(TaskLoaded(List.from(taskList)));
    }
  }

  void deleteTask(int index) {
    if (index >= 0 && index < taskList.length) {
      taskList.removeAt(index);
      emit(TaskLoaded(List.from(taskList)));
    }
  }
}