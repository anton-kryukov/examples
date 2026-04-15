import 'package:kanban_web/features/kanban/data/dto/kanban_dto.dart';

class KanbanTask {
  final int indicatorToMoId;
  final int parentId;
  final String name;
  final int order;

  const KanbanTask({
    required this.indicatorToMoId,
    required this.parentId,
    required this.name,
    required this.order,
  });

  KanbanTask copyWith({
    int? indicatorToMoId,
    int? parentId,
    String? name,
    int? order,
  }) {
    return KanbanTask(
      indicatorToMoId: indicatorToMoId ?? this.indicatorToMoId,
      parentId: parentId ?? this.parentId,
      name: name ?? this.name,
      order: order ?? this.order,
    );
  }

  static KanbanTask fromDto(RowDto dto) => KanbanTask(
    indicatorToMoId: dto.indicator_to_mo_id,
    parentId: dto.parent_id,
    name: dto.name,
    order: dto.order,
  );
}
