import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:autask/features/task/cubit/task_cubit.dart';
import 'package:autask/features/task/cubit/task_state.dart';

void main() {
  late TaskCubit taskCubit;

  setUp(() {
    taskCubit = TaskCubit();
  });

  tearDown(() {
    taskCubit.close();
  });

  group('TaskCubit CRUD Flow Test', () {
    
    // 1. Tes Initial State
    test('Initial state harus TaskInitial', () {
      expect(taskCubit.state is TaskInitial, true);
    });

    // 2. Tes Load Data (Flow: Loading -> Loaded)
    blocTest<TaskCubit, TaskState>(
      'Harus memancarkan [TaskLoading, TaskLoaded] saat loadTasks dipanggil',
      build: () => taskCubit,
      act: (cubit) => cubit.loadTasks(),
      expect: () => [
        isA<TaskLoading>(),
        isA<TaskLoaded>(),
      ],
    );

    // 3. Tes Add Task (Flow: Loaded)
    blocTest<TaskCubit, TaskState>(
      'Harus memancarkan TaskLoaded dengan 1 data setelah addTask',
      build: () => taskCubit,
      act: (cubit) => cubit.addTask("Belajar Flutter", "Materi BLoC"),
      expect: () => [
        isA<TaskLoaded>().having((s) => s.tasks.length, 'jumlah tugas', 1),
      ],
    );

    // 4. Tes Update Task
    blocTest<TaskCubit, TaskState>(
      'Harus mengubah data tugas saat updateTask dipanggil',
      build: () {
        taskCubit.addTask("Lama", "Deskripsi Lama");
        return taskCubit;
      },
      act: (cubit) => cubit.updateTask(0, "Baru", "Deskripsi Baru"),
      expect: () => [
        isA<TaskLoaded>().having((s) => s.tasks[0]['title'], 'title baru', 'Baru'),
      ],
    );

    // 5. Tes Delete Task
    blocTest<TaskCubit, TaskState>(
      'Harus menghapus data dan memancarkan list kosong setelah deleteTask',
      build: () {
        taskCubit.addTask("Hapus Saya", "Detail");
        return taskCubit;
      },
      act: (cubit) => cubit.deleteTask(0),
      expect: () => [
        isA<TaskLoaded>().having((s) => s.tasks.length, 'jumlah tugas', 0),
      ],
    );
  });
}