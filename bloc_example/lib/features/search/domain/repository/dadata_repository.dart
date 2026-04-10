import 'package:bloc_example/core/di/service_locator.dart';
import 'package:bloc_example/data/network/api_client.dart';
import 'package:bloc_example/features/search/data/dto/query_dto.dart';
import 'package:bloc_example/features/search/domain/model/company.dart';
import 'package:bloc_example/features/search/domain/repository/i_dadata_repository.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: IDadataRepository)
class DadataRepository implements IDadataRepository {
  final ApiClient apiClient = getIt<ApiClient>();

  @override
  Future<List<Company>> searchByInn({required String inn}) async {
    final companiesSuggestions = await apiClient.search(
      request: QueryDto(query: inn),
    );

    return companiesSuggestions.suggestions
        .map((e) => Company.fromDto(e))
        .toList();
  }

  @override
  Future<List<Company>> searchWithKpp({
    required String inn,
    required String kpp,
  }) async {
    final companiesSuggestions = await apiClient.search(
      request: QueryDto(query: '$inn/$kpp'),
    );

    return companiesSuggestions.suggestions
        .map((e) => Company.fromDto(e))
        .toList();
  }
}
