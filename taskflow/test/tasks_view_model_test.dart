import 'package:flutter_test/flutter_test.dart';
import 'package:taskflow/features/tasks/domain/task.dart';
import 'package:taskflow/features/tasks/presentation/tasks_view_model.dart';

import 'fake_task_repository.dart';

class FailingTaskRepository extends FakeTaskRepository {
  FailingTaskRepository() : super([]);

  @override
  Future<List<Task>> getTasks() async {
    throw Exception('Error al cargar tareas');
  }
}

void main() {
  test('lista vacía después de cargar cero tareas', () async {
    final model = TasksViewModel(FakeTaskRepository([]));
    await model.loadTasks();
    expect(model.isEmpty, isTrue);
    expect(model.errorMessage, isNull);
  });

  test('guarda errorMessage cuando getTasks falla', () async {
    final model = TasksViewModel(FailingTaskRepository());
    await model.loadTasks();
    expect(model.errorMessage, isNotNull);
  });
}
