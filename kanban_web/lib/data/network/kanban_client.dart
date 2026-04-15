import 'package:kanban_web/data/network/interceptors/api_key_interceptor.dart';
import 'package:kanban_web/data/network/interceptors/http_log_interceptor.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'kanban_client.g.dart';

@RestApi()
abstract class KanbanClient {
  factory KanbanClient(Dio dio, {String? baseUrl}) = _KanbanClient;

  factory KanbanClient.base({
    required String apiUrl,
    required String bearerToken,
  }) => KanbanClient(
    Dio()
      ..interceptors.addAll([
        BearerTokenInterceptor(bearerToken: bearerToken),
        HttpLogInterceptor(),
      ]),
    baseUrl: apiUrl,
  );

  @POST('/_api/indicators/get_mo_indicators')
  @MultiPart()
  Future<String> loadTasks({
    @Part(name: "period_start") required String periodStart,
    @Part(name: "period_end") required String periodEnd,
    @Part(name: "period_key") required String periodKey,
    @Part(name: "requested_mo_id") required int requestedMoId,
    @Part(name: "behaviour_key") required String behaviourKey,
    @Part(name: "with_result") required String withResult,
    @Part(name: "response_fields") required String responseFields,
    @Part(name: "auth_user_id") required int authUserId,
  });

  @POST('/_api/indicators/save_indicator_instance_field')
  @MultiPart()
  Future<String> saveIndicatorField({
    @Part(name: "period_start") required String periodStart,
    @Part(name: "period_end") required String periodEnd,
    @Part(name: "period_key") required String periodKey,
    @Part(name: "indicator_to_mo_id") required int indicatorToMoId,
    @Part(name: "field_name") required String fieldName,
    @Part(name: "field_value") required String fieldValue,
    @Part(name: "field_name") required String order,
    @Part(name: "field_value") required String orderValue,
    @Part(name: "auth_user_id") required int authUserId,
  });
}
