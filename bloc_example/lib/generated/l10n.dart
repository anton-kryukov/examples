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

  /// `Введите ИНН`
  String get inn_hint {
    return Intl.message('Введите ИНН', name: 'inn_hint', desc: '', args: []);
  }

  /// `Организации не найдены`
  String get not_found_message {
    return Intl.message(
      'Организации не найдены',
      name: 'not_found_message',
      desc: '',
      args: [],
    );
  }

  /// `Что-то пошло не так`
  String get error_message {
    return Intl.message(
      'Что-то пошло не так',
      name: 'error_message',
      desc: '',
      args: [],
    );
  }

  /// `Информация`
  String get details_title {
    return Intl.message(
      'Информация',
      name: 'details_title',
      desc: '',
      args: [],
    );
  }

  /// `Описание организации`
  String get details_description_title {
    return Intl.message(
      'Описание организации',
      name: 'details_description_title',
      desc: '',
      args: [],
    );
  }

  /// `Название`
  String get name_label {
    return Intl.message('Название', name: 'name_label', desc: '', args: []);
  }

  /// `ОГРН`
  String get ogrn_label {
    return Intl.message('ОГРН', name: 'ogrn_label', desc: '', args: []);
  }

  /// `КПП`
  String get kpp_label {
    return Intl.message('КПП', name: 'kpp_label', desc: '', args: []);
  }

  /// `Адрес`
  String get adress_label {
    return Intl.message('Адрес', name: 'adress_label', desc: '', args: []);
  }

  /// `Поиск организации по ИНН`
  String get search_title {
    return Intl.message(
      'Поиск организации по ИНН',
      name: 'search_title',
      desc: '',
      args: [],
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
