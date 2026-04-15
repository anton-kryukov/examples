import 'dart:async';

import 'package:kanban_web/core/router/app_router.dart';
import 'package:kanban_web/features/kanban/domain/model/kanban_task.dart';
import 'package:kanban_web/features/kanban/domain/repository/i_kanban_repository.dart';
import 'package:kanban_web/features/kanban/ui/cubit/kanban_cubit.dart';
import 'package:kanban_web/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';

import 'fakes/fake_kanban_repository.dart';

void main() {
  late FakeKanbanRepository kanbanRepository;

  setUp(() async {
    kanbanRepository = FakeKanbanRepository();
    await GetIt.instance.reset();
    GetIt.instance.registerFactory<IKanbanRepository>(() => kanbanRepository);
  });

  tearDown(() async {
    await GetIt.instance.reset();
  });

  testWidgets('shows kanban board', (WidgetTester tester) async {
    kanbanRepository.tasks = const [
      KanbanTask(
        indicatorToMoId: 10,
        parentId: 1,
        name: 'Папка Продажи',
        order: 1,
      ),
      KanbanTask(
        indicatorToMoId: 101,
        parentId: 1,
        name: 'Подготовить договор',
        order: 1,
      ),
      KanbanTask(
        indicatorToMoId: 20,
        parentId: 2,
        name: 'Папка В работе',
        order: 2,
      ),
      KanbanTask(
        indicatorToMoId: 202,
        parentId: 2,
        name: 'Созвон с клиентом',
        order: 1,
      ),
    ];

    await tester.pumpWidget(MyApp(appRouter: AppRouter()));
    await tester.pumpAndSettle();

    expect(find.text('Канбан-доска'), findsOneWidget);
    expect(find.text('Папка Продажи'), findsOneWidget);
    expect(find.text('Папка В работе'), findsOneWidget);
    expect(find.text('Подготовить договор'), findsOneWidget);
    expect(find.text('Созвон с клиентом'), findsOneWidget);
  });

  test('moves kanban task and saves target parent and order', () async {
    kanbanRepository.tasks = const [
      KanbanTask(
        indicatorToMoId: 10,
        parentId: 1,
        name: 'Папка Продажи',
        order: 1,
      ),
      KanbanTask(
        indicatorToMoId: 101,
        parentId: 1,
        name: 'Подготовить договор',
        order: 1,
      ),
      KanbanTask(
        indicatorToMoId: 20,
        parentId: 2,
        name: 'Папка В работе',
        order: 2,
      ),
      KanbanTask(
        indicatorToMoId: 202,
        parentId: 2,
        name: 'Созвон с клиентом',
        order: 1,
      ),
    ];

    final cubit = KanbanCubit(kanbanRepository: kanbanRepository);

    await cubit.loadBoard();
    await cubit.moveTask(taskId: 101, targetParentId: 2, targetIndex: 1);

    expect(kanbanRepository.saveRequests, [(101, 2, 2)]);
  });

  test('moves kanban task down inside same column', () async {
    kanbanRepository.tasks = const [
      KanbanTask(
        indicatorToMoId: 10,
        parentId: 1,
        name: 'Папка Продажи',
        order: 1,
      ),
      KanbanTask(
        indicatorToMoId: 101,
        parentId: 1,
        name: 'Подготовить договор',
        order: 1,
      ),
      KanbanTask(
        indicatorToMoId: 102,
        parentId: 1,
        name: 'Согласовать бюджет',
        order: 2,
      ),
      KanbanTask(
        indicatorToMoId: 103,
        parentId: 1,
        name: 'Отправить счет',
        order: 3,
      ),
    ];

    final cubit = KanbanCubit(kanbanRepository: kanbanRepository);

    await cubit.loadBoard();
    await cubit.moveTask(taskId: 102, targetParentId: 1, targetIndex: 3);

    expect(kanbanRepository.saveRequests, [(102, 1, 3)]);
  });

  test('moves kanban task up inside same column', () async {
    kanbanRepository.tasks = const [
      KanbanTask(
        indicatorToMoId: 10,
        parentId: 1,
        name: 'Папка Продажи',
        order: 1,
      ),
      KanbanTask(
        indicatorToMoId: 101,
        parentId: 1,
        name: 'Подготовить договор',
        order: 1,
      ),
      KanbanTask(
        indicatorToMoId: 102,
        parentId: 1,
        name: 'Согласовать бюджет',
        order: 2,
      ),
      KanbanTask(
        indicatorToMoId: 103,
        parentId: 1,
        name: 'Отправить счет',
        order: 3,
      ),
    ];

    final cubit = KanbanCubit(kanbanRepository: kanbanRepository);

    await cubit.loadBoard();
    await cubit.moveTask(taskId: 103, targetParentId: 1, targetIndex: 1);

    expect(kanbanRepository.saveRequests, [(103, 1, 2)]);

    final sourceColumn = cubit.state.columns.firstWhere(
      (column) => column.parentId == 1,
    );

    expect(sourceColumn.tasks.map((task) => task.indicatorToMoId).toList(), [
      10,
      103,
      101,
      102,
    ]);
  });

  test('queues task moves without blocking next drag action', () async {
    kanbanRepository.tasks = const [
      KanbanTask(
        indicatorToMoId: 10,
        parentId: 1,
        name: 'Папка Продажи',
        order: 1,
      ),
      KanbanTask(
        indicatorToMoId: 101,
        parentId: 1,
        name: 'Подготовить договор',
        order: 1,
      ),
      KanbanTask(
        indicatorToMoId: 102,
        parentId: 1,
        name: 'Согласовать бюджет',
        order: 2,
      ),
      KanbanTask(
        indicatorToMoId: 20,
        parentId: 2,
        name: 'Папка В работе',
        order: 2,
      ),
      KanbanTask(
        indicatorToMoId: 202,
        parentId: 2,
        name: 'Созвон с клиентом',
        order: 1,
      ),
    ];

    final firstSave = Completer<void>();
    final secondSave = Completer<void>();
    kanbanRepository.pendingSaveCompleters.addAll([firstSave, secondSave]);

    final cubit = KanbanCubit(kanbanRepository: kanbanRepository);

    await cubit.loadBoard();
    await cubit.moveTask(taskId: 101, targetParentId: 2, targetIndex: 1);
    await cubit.moveTask(taskId: 102, targetParentId: 2, targetIndex: 2);

    final targetColumn = cubit.state.columns.firstWhere(
      (column) => column.parentId == 2,
    );

    expect(
      targetColumn.tasks
          .map((task) => task.indicatorToMoId)
          .where((taskId) => taskId >= 100)
          .toList(),
      [202, 101, 102],
    );
    expect(cubit.state.isSaving, isTrue);
    expect(kanbanRepository.saveRequests, isEmpty);

    firstSave.complete();
    await Future<void>.delayed(Duration.zero);

    expect(kanbanRepository.saveRequests, [(101, 2, 2)]);
    expect(cubit.state.isSaving, isTrue);

    secondSave.complete();
    await Future<void>.delayed(Duration.zero);

    expect(kanbanRepository.saveRequests, [(101, 2, 2), (102, 2, 3)]);
    expect(cubit.state.isSaving, isFalse);
  });

  test('does not save when folder is moved into itself', () async {
    kanbanRepository.tasks = const [
      KanbanTask(
        indicatorToMoId: 10,
        parentId: 1,
        name: 'Папка Продажи',
        order: 1,
      ),
      KanbanTask(
        indicatorToMoId: 101,
        parentId: 1,
        name: 'Подготовить договор',
        order: 1,
      ),
    ];

    final cubit = KanbanCubit(kanbanRepository: kanbanRepository);

    await cubit.loadBoard();
    await cubit.moveTask(taskId: 10, targetParentId: 10, targetIndex: 0);

    expect(kanbanRepository.saveRequests, isEmpty);
    expect(cubit.state.errorMessage, 'Нельзя переместить папку в саму себя.');
    expect(
      cubit.state.columns.first.tasks.map((task) => task.indicatorToMoId),
      [10, 101],
    );
  });
}
