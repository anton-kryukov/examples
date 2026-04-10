import 'package:bloc_example/data/network/api_client.dart';
import 'package:injectable/injectable.dart';

@module
abstract class NetworkModule {
  /// Api ключ хранится тут, чтобы скрыть обфускацией кода

  @LazySingleton()
  ApiClient get apiClient => ApiClient.base(
    apiUrl: 'https://suggestions.dadata.ru',
    apiKey: 'b385509aa630bc19cca9736a46c404c04f27f60d',
  );
}
