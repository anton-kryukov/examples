// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ru locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'ru';

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "kanban_board_load_failed": MessageLookupByLibrary.simpleMessage(
      "Не удалось загрузить канбан-доску",
    ),
    "kanban_changes_saved": MessageLookupByLibrary.simpleMessage(
      "Изменения сохранены",
    ),
    "kanban_columns_count": (count) => "$count колонок",
    "kanban_drag_hint": MessageLookupByLibrary.simpleMessage(
      "Перетаскивайте карточки между колонками и внутри колонки. Изменения сохраняются сразу.",
    ),
    "kanban_folder_move_into_itself": MessageLookupByLibrary.simpleMessage(
      "Нельзя переместить папку в саму себя.",
    ),
    "kanban_folder_title": (id) => "Папка $id",
    "kanban_load_error": MessageLookupByLibrary.simpleMessage(
      "Не удалось загрузить задачи",
    ),
    "kanban_move_save_failed": MessageLookupByLibrary.simpleMessage(
      "Не удалось сохранить перемещение. Позиция восстановлена.",
    ),
    "kanban_subtitle": MessageLookupByLibrary.simpleMessage(
      "Оперативное управление задачами и статусами",
    ),
    "kanban_tasks_count": (count) => "$count задач",
    "kanban_title": MessageLookupByLibrary.simpleMessage("Канбан-доска"),
    "navigation_error": MessageLookupByLibrary.simpleMessage(
      "Ошибка навигации",
    ),
    "page_not_found": MessageLookupByLibrary.simpleMessage(
      "Страница не найдена",
    ),
    "retry_button": MessageLookupByLibrary.simpleMessage("Повторить"),
  };
}
