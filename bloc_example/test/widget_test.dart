import 'package:bloc_example/core/router/app_router.dart';
import 'package:bloc_example/features/details/ui/company_details_page.dart';
import 'package:bloc_example/features/search/domain/model/company.dart';
import 'package:bloc_example/features/search/domain/repository/i_dadata_repository.dart';
import 'package:bloc_example/generated/l10n.dart';
import 'package:bloc_example/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';

import 'fakes/fake_dadata_repository.dart';

void main() {
  late FakeDadataRepository repository;

  setUp(() async {
    repository = FakeDadataRepository();
    await GetIt.instance.reset();
    GetIt.instance.registerFactory<IDadataRepository>(() => repository);
  });

  tearDown(() async {
    await GetIt.instance.reset();
  });

  testWidgets('searches by INN and opens company details', (
    WidgetTester tester,
  ) async {
    final company = Company(
      name: 'ООО Ромашка',
      ogrn: '1027700132195',
      address: 'г. Москва, ул. Пушкина, д. 1',
      kpp: '770101001',
      inn: '7707083893',
    );

    repository.searchByInnResults[company.inn] = [company];

    await tester.pumpWidget(MyApp(appRouter: AppRouter()));
    await tester.pumpAndSettle();

    expect(find.text('Поиск организации по ИНН'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);

    await tester.enterText(find.byType(TextField), company.inn);
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pump();
    await tester.pumpAndSettle();

    expect(repository.searchByInnRequests, [company.inn]);
    expect(repository.searchWithKppRequests, isEmpty);
    expect(find.text(company.name), findsOneWidget);
    expect(find.text(company.ogrn), findsOneWidget);
    expect(find.text(company.kpp), findsOneWidget);

    await tester.tap(find.text(company.name));
    await tester.pumpAndSettle();

    expect(find.text('Информация'), findsOneWidget);
    expect(find.text('Описание организации'), findsOneWidget);
    expect(find.text(company.address), findsOneWidget);
  });

  testWidgets('shows not found message when repository returns no companies', (
    WidgetTester tester,
  ) async {
    repository.searchByInnResults['1234567890'] = const [];

    await tester.pumpWidget(MyApp(appRouter: AppRouter()));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), '1234567890');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pump();
    await tester.pumpAndSettle();

    expect(repository.searchByInnRequests, ['1234567890']);
    expect(repository.searchWithKppRequests, isEmpty);
    expect(find.text('Организации не найдены'), findsOneWidget);
  });

  testWidgets('loads details by route id without navigation extra', (
    WidgetTester tester,
  ) async {
    final targetCompany = Company(
      name: 'ООО Ромашка',
      ogrn: '1027700132195',
      address: 'г. Москва, ул. Пушкина, д. 1',
      kpp: '770101001',
      inn: '7707083893',
    );
    final anotherCompany = Company(
      name: 'ООО Василек',
      ogrn: '1027700132196',
      address: 'г. Москва, ул. Лермонтова, д. 2',
      kpp: '770101002',
      inn: '7707083893',
    );

    repository.searchWithKppResults[(targetCompany.inn, targetCompany.kpp)] = [
      targetCompany,
    ];

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          Strings.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('ru')],
        home: const CompanyDetailsPage(companyId: '7707083893:770101001'),
      ),
    );
    await tester.pump();
    await tester.pumpAndSettle();

    expect(repository.searchByInnRequests, isEmpty);
    expect(repository.searchWithKppRequests, [
      (targetCompany.inn, targetCompany.kpp),
    ]);
    expect(find.text('Информация'), findsOneWidget);
    expect(find.text(targetCompany.name), findsOneWidget);
    expect(find.text(targetCompany.address), findsOneWidget);
    expect(find.text(anotherCompany.name), findsNothing);
  });
}
