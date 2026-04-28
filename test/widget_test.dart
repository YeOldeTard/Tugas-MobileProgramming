import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mocktail/mocktail.dart'; // Tambahkan package mocktail jika perlu
import 'package:autask/features/task/pages/task_list_page.dart';
import 'package:autask/features/task/cubit/task_cubit.dart';
import 'package:autask/features/task/cubit/task_state.dart';

// Membuat Mock Cubit
class MockTaskCubit extends MockCubit<TaskState> implements TaskCubit {}

void main() {
  late MockTaskCubit mockTaskCubit;

  setUp(() {
    mockTaskCubit = MockTaskCubit();
  });

  // Fungsi pembantu untuk membungkus widget dengan Provider
  Widget createWidgetUnderTest() {
    return MaterialApp(
      home: BlocProvider<TaskCubit>.value(
        value: mockTaskCubit,
        child: const TaskListPage(),
      ),
    );
  }

  testWidgets('Menampilkan CircularProgressIndicator saat state Loading', (tester) async {
    when(() => mockTaskCubit.state).thenReturn(TaskLoading());

    await tester.pumpWidget(createWidgetUnderTest());

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('Menampilkan pesan "Belum ada task" saat data kosong', (tester) async {
    when(() => mockTaskCubit.state).thenReturn(TaskLoaded([]));

    await tester.pumpWidget(createWidgetUnderTest());

    expect(find.text("Belum ada task"), findsOneWidget);
  });

  testWidgets('Menampilkan list data saat state Loaded berisi data', (tester) async {
    when(() => mockTaskCubit.state).thenReturn(TaskLoaded([
      {"title": "Tugas 1", "detail": "Deskripsi 1"}
    ]));

    await tester.pumpWidget(createWidgetUnderTest());

    expect(find.text("Tugas 1"), findsOneWidget);
    expect(find.text("Deskripsi 1"), findsOneWidget);
  });
}