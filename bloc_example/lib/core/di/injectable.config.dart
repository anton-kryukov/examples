// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:bloc_example/core/di/modules/network_module.dart' as _i977;
import 'package:bloc_example/data/network/api_client.dart' as _i516;
import 'package:bloc_example/features/search/domain/repository/dadata_repository.dart'
    as _i433;
import 'package:bloc_example/features/search/domain/repository/i_dadata_repository.dart'
    as _i315;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final networkModule = _$NetworkModule();
    gh.lazySingleton<_i516.ApiClient>(() => networkModule.apiClient);
    gh.factory<_i315.IDadataRepository>(() => _i433.DadataRepository());
    return this;
  }
}

class _$NetworkModule extends _i977.NetworkModule {}
