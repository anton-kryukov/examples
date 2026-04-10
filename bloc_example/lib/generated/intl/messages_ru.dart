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
    "adress_label": MessageLookupByLibrary.simpleMessage("Адрес"),
    "details_description_title": MessageLookupByLibrary.simpleMessage(
      "Описание организации",
    ),
    "details_title": MessageLookupByLibrary.simpleMessage("Информация"),
    "error_message": MessageLookupByLibrary.simpleMessage(
      "Что-то пошло не так",
    ),
    "inn_hint": MessageLookupByLibrary.simpleMessage("Введите ИНН"),
    "kpp_label": MessageLookupByLibrary.simpleMessage("КПП"),
    "name_label": MessageLookupByLibrary.simpleMessage("Название"),
    "navigation_error": MessageLookupByLibrary.simpleMessage(
      "Ошибка навигации",
    ),
    "not_found_message": MessageLookupByLibrary.simpleMessage(
      "Организации не найдены",
    ),
    "ogrn_label": MessageLookupByLibrary.simpleMessage("ОГРН"),
    "page_not_found": MessageLookupByLibrary.simpleMessage(
      "Страница не найдена",
    ),
    "search_title": MessageLookupByLibrary.simpleMessage(
      "Поиск организации по ИНН",
    ),
  };
}
