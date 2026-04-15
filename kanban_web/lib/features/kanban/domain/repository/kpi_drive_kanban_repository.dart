import 'dart:convert' as convert;

import 'package:kanban_web/core/di/service_locator.dart';
import 'package:kanban_web/data/network/kanban_client.dart';
import 'package:kanban_web/features/kanban/data/dto/kanban_dto.dart';
import 'package:kanban_web/features/kanban/domain/model/kanban_task.dart';
import 'package:kanban_web/features/kanban/domain/repository/i_kanban_repository.dart';

class KpiDriveKanbanRepository implements IKanbanRepository {
  final KanbanClient kanbanClient = getIt<KanbanClient>();

  static const _requestedMoId = 42;
  static const _authUserId = 40;

  @override
  Future<List<KanbanTask>> loadTasks() async {
    final range = _currentMonthRange();

    final response = await kanbanClient.loadTasks(
      periodStart: range.start,
      periodEnd: range.end,
      periodKey: 'month',
      requestedMoId: _requestedMoId,
      behaviourKey: 'task,kpi_task',
      withResult: 'false',
      responseFields: 'name,indicator_to_mo_id,parent_id,order',
      authUserId: _authUserId,
    );

    final res = IndicatorsResultDto.fromJson(convert.jsonDecode(response));

    final tasks = res.DATA.rows.map((e) => KanbanTask.fromDto(e)).toList();

    return tasks;
  }

  @override
  Future<void> saveTaskPosition({
    required int indicatorToMoId,
    required int parentId,
    required int order,
  }) async {
    final range = _currentMonthRange();

    final response = await kanbanClient.saveIndicatorField(
      periodStart: range.start,
      periodEnd: range.end,
      periodKey: 'month',
      indicatorToMoId: indicatorToMoId,
      fieldName: 'parent_id',
      fieldValue: parentId.toString(),
      order: 'order',
      orderValue: order.toString(),
      authUserId: _authUserId,
    );

    final result = SaveIndicatorFieldResultDto.fromJson(
      convert.jsonDecode(response) as Map<String, dynamic>,
    );
    final errorMessage = result.MESSAGES.error;
    if (errorMessage != null && errorMessage.isNotEmpty) {
      throw Exception(errorMessage);
    }
  }

  _MonthRange _currentMonthRange() {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month);
    final end = DateTime(now.year, now.month + 1, 0);

    return _MonthRange(start: _formatDate(start), end: _formatDate(end));
  }

  String _formatDate(DateTime date) {
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '${date.year}-$month-$day';
  }
}

class _MonthRange {
  const _MonthRange({required this.start, required this.end});

  final String start;
  final String end;
}
