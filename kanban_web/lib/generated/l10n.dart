// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class Strings {
  Strings();

  static Strings? _current;

  static Strings get current {
    assert(
      _current != null,
      'No instance of Strings was loaded. Try to initialize the Strings delegate before accessing Strings.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<Strings> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = Strings();
      Strings._current = instance;

      return instance;
    });
  }

  static Strings of(BuildContext context) {
    final instance = Strings.maybeOf(context);
    assert(
      instance != null,
      'No instance of Strings present in the widget tree. Did you add Strings.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static Strings? maybeOf(BuildContext context) {
    return Localizations.of<Strings>(context, Strings);
  }

  /// `Не удалось загрузить задачи`
  String get kanban_load_error {
    return Intl.message(
      'Не удалось загрузить задачи',
      name: 'kanban_load_error',
      desc: '',
      args: [],
    );
  }

  /// `Повторить`
  String get retry_button {
    return Intl.message('Повторить', name: 'retry_button', desc: '', args: []);
  }

  /// `Канбан-доска`
  String get kanban_title {
    return Intl.message(
      'Канбан-доска',
      name: 'kanban_title',
      desc: '',
      args: [],
    );
  }

  /// `Оперативное управление задачами и статусами`
  String get kanban_subtitle {
    return Intl.message(
      'Оперативное управление задачами и статусами',
      name: 'kanban_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `{count} колонок`
  String kanban_columns_count(Object count) {
    return Intl.message(
      '$count колонок',
      name: 'kanban_columns_count',
      desc: '',
      args: [count],
    );
  }

  /// `Перетаскивайте карточки между колонками и внутри колонки. Изменения сохраняются сразу.`
  String get kanban_drag_hint {
    return Intl.message(
      'Перетаскивайте карточки между колонками и внутри колонки. Изменения сохраняются сразу.',
      name: 'kanban_drag_hint',
      desc: '',
      args: [],
    );
  }

  /// `{count} задач`
  String kanban_tasks_count(Object count) {
    return Intl.message(
      '$count задач',
      name: 'kanban_tasks_count',
      desc: '',
      args: [count],
    );
  }

  /// `Не удалось загрузить канбан-доску`
  String get kanban_board_load_failed {
    return Intl.message(
      'Не удалось загрузить канбан-доску',
      name: 'kanban_board_load_failed',
      desc: '',
      args: [],
    );
  }

  /// `Изменения сохранены`
  String get kanban_changes_saved {
    return Intl.message(
      'Изменения сохранены',
      name: 'kanban_changes_saved',
      desc: '',
      args: [],
    );
  }

  /// `Не удалось сохранить перемещение. Позиция восстановлена.`
  String get kanban_move_save_failed {
    return Intl.message(
      'Не удалось сохранить перемещение. Позиция восстановлена.',
      name: 'kanban_move_save_failed',
      desc: '',
      args: [],
    );
  }

  /// `Нельзя переместить папку в саму себя.`
  String get kanban_folder_move_into_itself {
    return Intl.message(
      'Нельзя переместить папку в саму себя.',
      name: 'kanban_folder_move_into_itself',
      desc: '',
      args: [],
    );
  }

  /// `Папка {id}`
  String kanban_folder_title(Object id) {
    return Intl.message(
      'Папка $id',
      name: 'kanban_folder_title',
      desc: '',
      args: [id],
    );
  }

  /// `Ошибка навигации`
  String get navigation_error {
    return Intl.message(
      'Ошибка навигации',
      name: 'navigation_error',
      desc: '',
      args: [],
    );
  }

  /// `Страница не найдена`
  String get page_not_found {
    return Intl.message(
      'Страница не найдена',
      name: 'page_not_found',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<Strings> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[Locale.fromSubtags(languageCode: 'ru')];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<Strings> load(Locale locale) => Strings.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
