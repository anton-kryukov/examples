import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:kanban_web/features/kanban/domain/model/kanban_column.dart';

part 'kanban_state.freezed.dart';

@freezed
abstract class KanbanState with _$KanbanState {
  const KanbanState._();

  const factory KanbanState({
    @Default(false) bool isLoading,
    @Default(<KanbanColumn>[]) List<KanbanColumn> columns,
    String? errorMessage,
    String? infoMessage,
    @Default(false) bool isSaving,
  }) = _KanbanState;

  bool get hasBoard => columns.isNotEmpty;

  KanbanState clearedMessages() =>
      copyWith(errorMessage: null, infoMessage: null);

  KanbanState clearedErrorMessage() => copyWith(errorMessage: null);

  KanbanState clearedInfoMessage() => copyWith(infoMessage: null);
}
