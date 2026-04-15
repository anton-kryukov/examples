import 'package:kanban_web/data/network/kanban_client.dart';
import 'package:injectable/injectable.dart';

@module
abstract class NetworkModule {
  @LazySingleton()
  KanbanClient get kanbanClient => KanbanClient.base(
    apiUrl: 'https://api.dev.kpi-drive.ru',
    bearerToken: '5c3964b8e3ee4755f2cc0febb851e2f8',
  );
}
