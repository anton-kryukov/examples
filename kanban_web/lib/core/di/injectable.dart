import 'package:kanban_web/core/di/injectable.config.dart';
import 'package:kanban_web/features/kanban/domain/repository/kpi_drive_kanban_repository.dart';
import 'package:kanban_web/features/kanban/domain/repository/i_kanban_repository.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

@InjectableInit()
void configureDependencies() {
  final getIt = GetIt.instance;
  getIt.init();

  if (!getIt.isRegistered<IKanbanRepository>()) {
    getIt.registerLazySingleton<IKanbanRepository>(
      KpiDriveKanbanRepository.new,
    );
  }
}
