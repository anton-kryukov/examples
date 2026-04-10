import 'package:bloc_example/data/network/interceptors/api_key_interceptor.dart';
import 'package:bloc_example/data/network/interceptors/http_log_interceptor.dart';
import 'package:bloc_example/features/search/data/dto/query_dto.dart';
import 'package:bloc_example/features/search/data/dto/companies_result_dto.dart';

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'api_client.g.dart';

@RestApi()
abstract class ApiClient {
  factory ApiClient(Dio dio, {String? baseUrl}) = _ApiClient;

  factory ApiClient.base({required String apiUrl, required String apiKey}) =>
      ApiClient(
        Dio()
          ..interceptors.addAll([
            ApiKeyInterceptor(apiKey: apiKey),
            HttpLogInterceptor(),
          ]),
        baseUrl: apiUrl,
      );

  @POST('/suggestions/api/4_1/rs/findById/party')
  Future<CompaniesResultDto> search({@Body() required QueryDto request});
}
